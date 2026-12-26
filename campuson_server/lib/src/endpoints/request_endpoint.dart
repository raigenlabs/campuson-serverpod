import 'package:serverpod/serverpod.dart';

import '../generated/future_calls.dart';
import '../generated/protocol.dart';
import '../services/auth_guard.dart';
import '../services/expiration_service.dart';
import '../services/matching_engine.dart';
import '../services/realtime_hub.dart';
import '../services/request_parser_service.dart';

class RequestEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Parses natural-language input into structured fields for review.
  Future<ParsedRequest> parseNaturalLanguage(
    Session session,
    String rawText,
  ) async {
    final ctx = await AuthGuard.requireVerifiedStudent(session);
    return RequestParserService.parse(
      session,
      rawText: rawText,
      campusLocations: ctx.campus.locations,
    );
  }

  /// Publishes a Flash Request, schedules expiration, and triggers Smart Matching.
  Future<RequestWithCreator> createRequest(
    Session session, {
    required String title,
    required String description,
    required RequestCategory category,
    required RequestIntent intent,
    required List<String> itemKeywords,
    required String location,
    required UrgencyLevel urgency,
    required DateTime requiredBy,
    DateTime? returnBy,
    String? imageUrl,
  }) async {
    final ctx = await AuthGuard.requireVerifiedStudent(session);
    final cleanTitle = title.trim();
    final cleanDesc = description.trim();
    final cleanLoc = location.trim();
    if (cleanTitle.isEmpty || cleanDesc.isEmpty || cleanLoc.isEmpty) {
      throw ArgumentError('Title, description, and location are required.');
    }

    final now = DateTime.now().toUtc();
    final reqByUtc = requiredBy.toUtc();
    final expiresAt =
        reqByUtc.isAfter(now) ? reqByUtc : now.add(const Duration(minutes: 30));

    final normalizedKeywords = itemKeywords
        .map((k) => k.trim().toLowerCase())
        .where((k) => k.isNotEmpty)
        .toSet()
        .toList();
    if (normalizedKeywords.isEmpty) {
      normalizedKeywords.addAll(
        RequestParserService.extractKeywords('$cleanTitle $cleanDesc'),
      );
    }

    final created = await CampusRequest.db.insertRow(
      session,
      CampusRequest(
        campusId: ctx.campus.id!,
        creatorId: ctx.profile.id!,
        title: cleanTitle,
        description: cleanDesc,
        category: category,
        intent: intent,
        itemKeywords: normalizedKeywords,
        location: cleanLoc,
        urgency: urgency,
        requiredBy: expiresAt,
        returnBy: returnBy?.toUtc(),
        expiresAt: expiresAt,
        imageUrl: imageUrl?.trim(),
        status: RequestStatus.active,
        isSeeded: false,
        createdAt: now,
        updatedAt: now,
      ),
    );

    // Schedule server-authoritative expiration check at deadline
    // (handled by ExpirationFutureCall + on-read ExpirationService)
    final delay = expiresAt.difference(now);
    if (delay > Duration.zero) {
      await session.serverpod.futureCalls
          .callWithDelay(delay + const Duration(seconds: 2))
          .expiration
          .expireCheck(ctx.campus.id!);
    }

    // Run Smart Campus Matching
    final matches = await MatchingEngine.evaluateMatchesForRequest(
      session,
      created,
    );

    // Reload in case status updated to matched
    final refreshed = await CampusRequest.db.findById(session, created.id!);

    await RealtimeHub.publishCampusEvent(
      session,
      campusId: ctx.campus.id!,
      eventType: 'request.created',
      entityId: created.id!,
      title: 'New Flash Request',
      message: '${ctx.profile.name} needs "${created.title}" near ${created.location}',
    );

    return RequestWithCreator(
      request: refreshed ?? created,
      creator: AuthGuard.toPublicStudent(ctx.profile),
      matchCount: matches.length,
    );
  }

  /// Lists campus-scoped Flash Requests, automatically expiring overdue ones.
  Future<List<RequestWithCreator>> listRequests(
    Session session, {
    RequestCategory? category,
    RequestIntent? intent,
    String? searchQuery,
    bool includeInactive = false,
    bool onlyMine = false,
    int limit = 30,
    int offset = 0,
  }) async {
    final ctx = await AuthGuard.requireVerifiedStudent(session);
    final campusId = ctx.campus.id!;
    await ExpirationService.expireOverdueRequests(session, campusId: campusId);
    final now = DateTime.now().toUtc();

    final rows = await CampusRequest.db.find(
      session,
      where: (t) {
        var cond = t.campusId.equals(campusId);
        if (onlyMine) {
          cond = cond & t.creatorId.equals(ctx.profile.id!);
        } else if (!includeInactive) {
          cond = cond &
              (t.status.equals(RequestStatus.active) |
                  t.status.equals(RequestStatus.matched) |
                  t.status.equals(RequestStatus.inProgress)) &
              (t.expiresAt > now);
        }
        if (category != null) {
          cond = cond & t.category.equals(category);
        }
        if (intent != null) {
          cond = cond & t.intent.equals(intent);
        }
        if (searchQuery != null && searchQuery.trim().isNotEmpty) {
          final q = '%${searchQuery.trim()}%';
          cond = cond &
              (t.title.ilike(q) | t.description.ilike(q) | t.location.ilike(q));
        }
        return cond;
      },
      orderBy: (t) => t.createdAt.desc(),
      limit: limit.clamp(1, 100),
      offset: offset < 0 ? 0 : offset,
    );

    final result = <RequestWithCreator>[];
    for (final req in rows) {
      final creator = await StudentProfile.db.findById(session, req.creatorId);
      if (creator == null) continue;
      final matchCount = await CampusMatch.db.count(
        session,
        where: (t) =>
            t.requestId.equals(req.id!) &
            (t.status.equals(MatchStatus.suggested) |
                t.status.equals(MatchStatus.accepted)),
      );
      result.add(
        RequestWithCreator(
          request: req,
          creator: AuthGuard.toPublicStudent(creator),
          matchCount: matchCount,
        ),
      );
    }
    return result;
  }

  Future<RequestWithCreator> getRequestDetails(
    Session session,
    int requestId,
  ) async {
    final ctx = await AuthGuard.requireVerifiedStudent(session);
    await ExpirationService.expireOverdueRequests(
      session,
      campusId: ctx.campus.id!,
    );

    final req = await CampusRequest.db.findById(session, requestId);
    if (req == null || req.campusId != ctx.campus.id) {
      throw StateError('Request not found in your campus.');
    }
    final creator = await StudentProfile.db.findById(session, req.creatorId);
    if (creator == null) {
      throw StateError('Creator profile not found.');
    }
    final matchCount = await CampusMatch.db.count(
      session,
      where: (t) =>
          t.requestId.equals(req.id!) &
          (t.status.equals(MatchStatus.suggested) |
              t.status.equals(MatchStatus.accepted)),
    );
    return RequestWithCreator(
      request: req,
      creator: AuthGuard.toPublicStudent(creator),
      matchCount: matchCount,
    );
  }

  Future<CampusRequest> cancelRequest(
    Session session,
    int requestId,
  ) async {
    final ctx = await AuthGuard.requireVerifiedStudent(session);
    final req = await CampusRequest.db.findById(session, requestId);
    if (req == null || req.campusId != ctx.campus.id) {
      throw StateError('Request not found.');
    }
    if (req.creatorId != ctx.profile.id) {
      throw StateError('Only the creator can cancel this request.');
    }
    if (req.status == RequestStatus.fulfilled) {
      throw StateError('Fulfilled requests cannot be cancelled.');
    }

    final now = DateTime.now().toUtc();
    req.status = RequestStatus.cancelled;
    req.updatedAt = now;
    await CampusRequest.db.updateRow(session, req);

    final pendingMatches = await CampusMatch.db.find(
      session,
      where: (t) =>
          t.requestId.equals(req.id!) & t.status.equals(MatchStatus.suggested),
    );
    for (final m in pendingMatches) {
      m.status = MatchStatus.cancelled;
      m.updatedAt = now;
      await CampusMatch.db.updateRow(session, m);
    }

    await RealtimeHub.publishCampusEvent(
      session,
      campusId: ctx.campus.id!,
      eventType: 'request.cancelled',
      entityId: req.id!,
      title: 'Request Cancelled',
      message: '"${req.title}" was cancelled.',
    );

    return req;
  }

  /// Marks an in-progress or matched request as fulfilled inside a transaction.
  Future<CampusRequest> fulfillRequest(
    Session session,
    int requestId,
  ) async {
    final ctx = await AuthGuard.requireVerifiedStudent(session);
    final now = DateTime.now().toUtc();

    final updatedReq = await session.db.transaction((transaction) async {
      final req = await CampusRequest.db.findById(
        session,
        requestId,
        transaction: transaction,
      );
      if (req == null || req.campusId != ctx.campus.id) {
        throw StateError('Request not found in your campus.');
      }
      if (req.creatorId != ctx.profile.id) {
        throw StateError('Only the requester can confirm fulfillment.');
      }
      if (req.status == RequestStatus.expired ||
          req.status == RequestStatus.cancelled) {
        throw StateError('Cannot fulfill an expired or cancelled request.');
      }
      if (req.status == RequestStatus.fulfilled) {
        return req;
      }

      req.status = RequestStatus.fulfilled;
      req.updatedAt = now;
      await CampusRequest.db.updateRow(session, req, transaction: transaction);

      int? helperId;
      if (req.acceptedMatchId != null) {
        final match = await CampusMatch.db.findById(
          session,
          req.acceptedMatchId!,
          transaction: transaction,
        );
        if (match != null) {
          match.status = MatchStatus.fulfilled;
          match.updatedAt = now;
          await CampusMatch.db.updateRow(
            session,
            match,
            transaction: transaction,
          );
          helperId = match.offerOwnerId;

          final offer = await MarketplaceOffer.db.findById(
            session,
            match.offerId,
            transaction: transaction,
          );
          if (offer != null) {
            // Lend items return to available; sell/giveAway become completed
            offer.status = offer.offerType == OfferType.lend
                ? OfferStatus.available
                : OfferStatus.completed;
            offer.updatedAt = now;
            await MarketplaceOffer.db.updateRow(
              session,
              offer,
              transaction: transaction,
            );
          }
        }
      }

      // Increment completed exchanges for both students
      final requester = await StudentProfile.db.findById(
        session,
        req.creatorId,
        transaction: transaction,
      );
      if (requester != null) {
        requester.completedExchanges += 1;
        requester.updatedAt = now;
        await StudentProfile.db.updateRow(
          session,
          requester,
          transaction: transaction,
        );
      }

      if (helperId != null) {
        final helper = await StudentProfile.db.findById(
          session,
          helperId,
          transaction: transaction,
        );
        if (helper != null) {
          helper.completedExchanges += 1;
          helper.updatedAt = now;
          await StudentProfile.db.updateRow(
            session,
            helper,
            transaction: transaction,
          );
        }

        await CampusNotification.db.insertRow(
          session,
          CampusNotification(
            recipientId: helperId,
            campusId: ctx.campus.id!,
            type: NotificationType.requestFulfilled,
            title: 'Exchange fulfilled!',
            body: '${ctx.profile.name} marked "${req.title}" as fulfilled.',
            relatedEntityType: 'request',
            relatedEntityId: req.id!,
            isRead: false,
            createdAt: now,
          ),
          transaction: transaction,
        );
      }

      return req;
    });

    await RealtimeHub.publishCampusEvent(
      session,
      campusId: ctx.campus.id!,
      eventType: 'request.fulfilled',
      entityId: updatedReq.id!,
      title: 'Request Fulfilled',
      message: '"${updatedReq.title}" was fulfilled.',
    );

    return updatedReq;
  }
}
