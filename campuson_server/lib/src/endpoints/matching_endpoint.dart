import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/auth_guard.dart';
import '../services/expiration_service.dart';
import '../services/messaging_service.dart';
import '../services/realtime_hub.dart';

class MatchingEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Returns ranked Smart Matches for a given request in the caller's campus.
  Future<List<MatchWithDetails>> getMatchesForRequest(
    Session session,
    int requestId,
  ) async {
    final ctx = await AuthGuard.requireVerifiedStudent(session);
    await ExpirationService.expireOverdueRequests(
      session,
      campusId: ctx.campus.id!,
    );

    final request = await CampusRequest.db.findById(session, requestId);
    if (request == null || request.campusId != ctx.campus.id) {
      throw StateError('Request not found in your campus.');
    }

    final matches = await CampusMatch.db.find(
      session,
      where: (t) =>
          t.requestId.equals(requestId) &
          t.status.notEquals(MatchStatus.declined) &
          t.status.notEquals(MatchStatus.cancelled),
      orderBy: (t) => t.score.desc(),
    );

    return _hydrateMatches(session, matches);
  }

  /// Returns Smart Matches where the caller owns the matching offer.
  Future<List<MatchWithDetails>> getMyIncomingMatches(Session session) async {
    final ctx = await AuthGuard.requireVerifiedStudent(session);
    await ExpirationService.expireOverdueRequests(
      session,
      campusId: ctx.campus.id!,
    );

    final matches = await CampusMatch.db.find(
      session,
      where: (t) =>
          t.campusId.equals(ctx.campus.id!) &
          t.offerOwnerId.equals(ctx.profile.id!) &
          (t.status.equals(MatchStatus.suggested) |
              t.status.equals(MatchStatus.accepted)),
      orderBy: (t) => t.score.desc(),
      limit: 30,
    );

    return _hydrateMatches(session, matches);
  }

  /// Atomically accepts a match, reserves the offer, updates request status,
  /// creates/opens a conversation, and notifies the requester.
  Future<MatchWithDetails> acceptMatch(
    Session session,
    int matchId,
  ) async {
    final ctx = await AuthGuard.requireVerifiedStudent(session);
    final now = DateTime.now().toUtc();

    final accepted = await session.db.transaction((transaction) async {
      final match = await CampusMatch.db.findById(
        session,
        matchId,
        transaction: transaction,
      );
      if (match == null || match.campusId != ctx.campus.id) {
        throw StateError('Match not found in your campus.');
      }
      if (match.offerOwnerId != ctx.profile.id &&
          match.requesterId != ctx.profile.id) {
        throw StateError('Only match participants can accept this match.');
      }
      if (match.status != MatchStatus.suggested) {
        throw StateError('This match is no longer pending.');
      }

      final request = await CampusRequest.db.findById(
        session,
        match.requestId,
        transaction: transaction,
      );
      if (request == null ||
          request.expiresAt.isBefore(now) ||
          (request.status != RequestStatus.active &&
              request.status != RequestStatus.matched)) {
        throw StateError('This request is no longer active or has expired.');
      }

      final offer = await MarketplaceOffer.db.findById(
        session,
        match.offerId,
        transaction: transaction,
      );
      if (offer == null || offer.status != OfferStatus.available) {
        throw StateError('This resource is no longer available.');
      }

      // Reserve the offer to prevent conflicting acceptance
      offer.status = OfferStatus.reserved;
      offer.updatedAt = now;
      await MarketplaceOffer.db.updateRow(
        session,
        offer,
        transaction: transaction,
      );

      // Update request to inProgress
      request.status = RequestStatus.inProgress;
      request.acceptedMatchId = match.id;
      request.updatedAt = now;
      await CampusRequest.db.updateRow(
        session,
        request,
        transaction: transaction,
      );

      // Cancel other suggested matches for this request
      final competing = await CampusMatch.db.find(
        session,
        where: (t) =>
            t.requestId.equals(request.id!) &
            t.id.notEquals(match.id!) &
            t.status.equals(MatchStatus.suggested),
        transaction: transaction,
      );
      for (final other in competing) {
        other.status = MatchStatus.cancelled;
        other.updatedAt = now;
        await CampusMatch.db.updateRow(
          session,
          other,
          transaction: transaction,
        );
      }

      // Create or open conversation outside/after or inside
      match.status = MatchStatus.accepted;
      match.updatedAt = now;
      await CampusMatch.db.updateRow(session, match, transaction: transaction);

      return match;
    });

    final request = await CampusRequest.db.findById(session, accepted.requestId);
    final offer = await MarketplaceOffer.db.findById(session, accepted.offerId);

    final conversation = await MessagingService.getOrCreateConversation(
      session,
      campusId: ctx.campus.id!,
      studentAId: accepted.requesterId,
      studentBId: accepted.offerOwnerId,
      contextType: 'request',
      contextEntityId: accepted.requestId,
      contextTitle: request?.title ?? offer?.title ?? 'Smart Match',
    );

    accepted.conversationId = conversation.id;
    accepted.updatedAt = DateTime.now().toUtc();
    await CampusMatch.db.updateRow(session, accepted);

    // Notify the other party
    final otherUserId = ctx.profile.id == accepted.offerOwnerId
        ? accepted.requesterId
        : accepted.offerOwnerId;
    await CampusNotification.db.insertRow(
      session,
      CampusNotification(
        recipientId: otherUserId,
        campusId: ctx.campus.id!,
        type: NotificationType.requestAccepted,
        title: 'Match accepted!',
        body:
            '${ctx.profile.name} accepted "${request?.title ?? 'your request'}". Tap to chat.',
        relatedEntityType: 'conversation',
        relatedEntityId: conversation.id!,
        isRead: false,
        createdAt: DateTime.now().toUtc(),
      ),
    );

    await RealtimeHub.publishUserEvent(
      session,
      studentId: otherUserId,
      campusId: ctx.campus.id!,
      eventType: 'match.accepted',
      entityId: conversation.id!,
      title: 'Match Accepted',
      message: '${ctx.profile.name} accepted the match. Chat is open!',
    );

    await RealtimeHub.publishCampusEvent(
      session,
      campusId: ctx.campus.id!,
      eventType: 'request.updated',
      entityId: accepted.requestId,
      title: 'Request In Progress',
      message: '"${request?.title ?? 'Request'}" is now in progress.',
    );

    final hydrated = await _hydrateMatches(session, [accepted]);
    return hydrated.first;
  }

  Future<CampusMatch> declineMatch(
    Session session,
    int matchId,
  ) async {
    final ctx = await AuthGuard.requireVerifiedStudent(session);
    final match = await CampusMatch.db.findById(session, matchId);
    if (match == null || match.campusId != ctx.campus.id) {
      throw StateError('Match not found.');
    }
    if (match.offerOwnerId != ctx.profile.id &&
        match.requesterId != ctx.profile.id) {
      throw StateError('Only match participants can decline.');
    }
    match.status = MatchStatus.declined;
    match.updatedAt = DateTime.now().toUtc();
    return CampusMatch.db.updateRow(session, match);
  }

  Future<List<MatchWithDetails>> _hydrateMatches(
    Session session,
    List<CampusMatch> matches,
  ) async {
    final result = <MatchWithDetails>[];
    for (final m in matches) {
      final req = await CampusRequest.db.findById(session, m.requestId);
      final off = await MarketplaceOffer.db.findById(session, m.offerId);
      final requester = await StudentProfile.db.findById(session, m.requesterId);
      final owner = await StudentProfile.db.findById(session, m.offerOwnerId);
      if (req == null || off == null || requester == null || owner == null) {
        continue;
      }
      result.add(
        MatchWithDetails(
          match: m,
          request: req,
          offer: off,
          requester: AuthGuard.toPublicStudent(requester),
          offerOwner: AuthGuard.toPublicStudent(owner),
        ),
      );
    }
    return result;
  }
}
