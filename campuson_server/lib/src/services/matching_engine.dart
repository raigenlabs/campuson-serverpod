import 'dart:math' as math;

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'realtime_hub.dart';
import 'request_parser_service.dart';

/// Transparent, weighted Smart Campus Matching engine.
/// Works 100% deterministically using normalized text, synonyms, categories,
/// campus locations, and availability windows without requiring external AI.
class MatchingEngine {
  MatchingEngine._();

  static const double weightItem = 0.40;
  static const double weightIntent = 0.20;
  static const double weightCategory = 0.15;
  static const double weightLocation = 0.15;
  static const double weightAvailability = 0.10;
  static const double minimumMatchScore = 30.0;

  static const Map<String, List<String>> _synonyms = {
    'calculator': ['calc', 'scientific', 'casio', 'fx'],
    'scientific': ['calc', 'calculator', 'casio'],
    'chair': ['seat', 'seating', 'stool', 'study'],
    'desk': ['table', 'study'],
    'table': ['desk', 'study'],
    'charger': ['adapter', 'power', 'cable', 'usb', 'typec'],
    'laptop': ['notebook', 'macbook', 'pc'],
    'book': ['textbook', 'notes', 'manual', 'guide'],
    'notes': ['book', 'textbook', 'pdf', 'handout'],
    'id': ['card', 'identity', 'icard', 'student'],
    'card': ['id', 'identity', 'icard'],
    'cycle': ['bicycle', 'bike'],
    'bicycle': ['cycle', 'bike'],
    'racket': ['racquet', 'badminton', 'tennis'],
    'kettle': ['boiler', 'electric', 'hostel'],
  };

  /// Evaluates all eligible active offers in the same campus for [request].
  static Future<List<CampusMatch>> evaluateMatchesForRequest(
    Session session,
    CampusRequest request, {
    bool notifyUsers = true,
  }) async {
    final now = DateTime.now().toUtc();
    if (request.expiresAt.isBefore(now) ||
        (request.status != RequestStatus.active &&
            request.status != RequestStatus.matched)) {
      return [];
    }

    final offers = await MarketplaceOffer.db.find(
      session,
      where: (t) =>
          t.campusId.equals(request.campusId) &
          t.status.equals(OfferStatus.available) &
          t.ownerId.notEquals(request.creatorId),
    );

    final createdMatches = <CampusMatch>[];
    for (final offer in offers) {
      final result = scoreRequestAgainstOffer(request, offer);
      if (result == null || result.score < minimumMatchScore) continue;

      final existing = await CampusMatch.db.findFirstRow(
        session,
        where: (t) =>
            t.requestId.equals(request.id!) & t.offerId.equals(offer.id!),
      );
      if (existing != null) {
        if (existing.status == MatchStatus.suggested) {
          existing.score = result.score;
          existing.matchReasons = result.reasons;
          existing.updatedAt = now;
          await CampusMatch.db.updateRow(session, existing);
        }
        continue;
      }

      final match = await CampusMatch.db.insertRow(
        session,
        CampusMatch(
          campusId: request.campusId,
          requestId: request.id!,
          offerId: offer.id!,
          offerOwnerId: offer.ownerId,
          requesterId: request.creatorId,
          score: result.score,
          matchReasons: result.reasons,
          status: MatchStatus.suggested,
          createdAt: now,
          updatedAt: now,
        ),
      );
      createdMatches.add(match);

      if (notifyUsers) {
        // Notify offer owner when a high-relevance match is found
        if (result.score >= 45.0) {
          await CampusNotification.db.insertRow(
            session,
            CampusNotification(
              recipientId: offer.ownerId,
              campusId: request.campusId,
              type: NotificationType.newMatch,
              title: 'New ${result.score.round()}% match for your listing',
              body:
                  'A student needs "${request.title}" near ${request.location}.',
              relatedEntityType: 'request',
              relatedEntityId: request.id!,
              isRead: false,
              createdAt: now,
            ),
          );
          await RealtimeHub.publishUserEvent(
            session,
            studentId: offer.ownerId,
            campusId: request.campusId,
            eventType: 'match.created',
            entityId: match.id!,
            title: 'Smart Match (${result.score.round()}%)',
            message: 'Your "${offer.title}" matches "${request.title}".',
          );
        }
      }
    }

    if (createdMatches.isNotEmpty) {
      if (request.status == RequestStatus.active) {
        request.status = RequestStatus.matched;
        request.updatedAt = now;
        await CampusRequest.db.updateRow(session, request);
      }

      if (notifyUsers) {
        createdMatches.sort((a, b) => b.score.compareTo(a.score));
        final top = createdMatches.first;
        await CampusNotification.db.insertRow(
          session,
          CampusNotification(
            recipientId: request.creatorId,
            campusId: request.campusId,
            type: NotificationType.newMatch,
            title:
                '${createdMatches.length} Smart Match${createdMatches.length > 1 ? 'es' : ''} found!',
            body:
                'Top match (${top.score.round()}%) ready for "${request.title}".',
            relatedEntityType: 'request',
            relatedEntityId: request.id!,
            isRead: false,
            createdAt: now,
          ),
        );
        await RealtimeHub.publishUserEvent(
          session,
          studentId: request.creatorId,
          campusId: request.campusId,
          eventType: 'match.created',
          entityId: request.id!,
          title: 'Smart Match Found',
          message:
              '${createdMatches.length} match(es) found for "${request.title}".',
        );
      }
    }

    return createdMatches;
  }

  /// Re-evaluates active, non-expired requests in the same campus when [offer] is published.
  static Future<List<CampusMatch>> evaluateMatchesForOffer(
    Session session,
    MarketplaceOffer offer, {
    bool notifyUsers = true,
  }) async {
    if (offer.status != OfferStatus.available) return [];
    final now = DateTime.now().toUtc();

    final requests = await CampusRequest.db.find(
      session,
      where: (t) =>
          t.campusId.equals(offer.campusId) &
          t.creatorId.notEquals(offer.ownerId) &
          (t.status.equals(RequestStatus.active) |
              t.status.equals(RequestStatus.matched)) &
          (t.expiresAt > now),
    );

    final matches = <CampusMatch>[];
    for (final request in requests) {
      final created = await evaluateMatchesForRequest(
        session,
        request,
        notifyUsers: notifyUsers,
      );
      matches.addAll(created);
    }
    return matches;
  }

  /// Computes normalized score (0-100) and human-readable reasons.
  /// Returns null if intent or availability makes the offer incompatible.
  static ({double score, List<String> reasons})? scoreRequestAgainstOffer(
    CampusRequest request,
    MarketplaceOffer offer,
  ) {
    // 1. Intent compatibility check (hard gate for incompatible intents)
    final intentScore = _scoreIntent(request.intent, offer.offerType);
    if (intentScore <= 0.0) return null;

    // 2. Availability & deadline compatibility
    final availScore = _scoreAvailability(request, offer);
    if (availScore <= 0.0) return null;

    // 3. Item relevance (40%)
    final itemResult = _scoreItemRelevance(request, offer);

    // 4. Category relevance (15%)
    final catScore = _scoreCategory(request.category, offer.category);

    // 5. Location relevance (15%)
    final locResult = _scoreLocation(request.location, offer.location);

    final weighted = (itemResult.score * weightItem) +
        (intentScore * weightIntent) +
        (catScore * weightCategory) +
        (locResult.score * weightLocation) +
        (availScore * weightAvailability);

    final normalizedPercent =
        double.parse((weighted * 100.0).clamp(0.0, 100.0).toStringAsFixed(1));

    final reasons = <String>[];
    if (itemResult.exactMatch) {
      reasons.add('Exact item match');
    } else if (itemResult.score >= 0.5) {
      reasons.add('Strong keyword match');
    } else if (itemResult.score > 0.15) {
      reasons.add('Related item');
    }

    if (intentScore >= 0.9) {
      reasons.add(
        offer.offerType == OfferType.lend
            ? 'Available for borrowing'
            : offer.offerType == OfferType.giveAway
                ? 'Available free on campus'
                : 'Available to buy',
      );
    } else if (intentScore >= 0.6) {
      reasons.add('Compatible listing type');
    }

    if (catScore >= 0.9) {
      reasons.add('Matching category');
    }

    if (locResult.exact) {
      reasons.add('Near ${offer.location}');
    } else if (locResult.score >= 0.5) {
      reasons.add('Nearby campus area');
    } else {
      reasons.add('Same campus');
    }

    if (availScore >= 0.9) {
      reasons.add('Available before your deadline');
    }

    return (score: normalizedPercent, reasons: reasons);
  }

  static double _scoreIntent(RequestIntent intent, OfferType offerType) {
    switch (intent) {
      case RequestIntent.borrow:
        if (offerType == OfferType.lend) return 1.0;
        if (offerType == OfferType.giveAway) return 0.85;
        return 0.0; // Selling does not satisfy a pure borrow request
      case RequestIntent.buy:
        if (offerType == OfferType.sell) return 1.0;
        if (offerType == OfferType.giveAway) return 0.9;
        return 0.0;
      case RequestIntent.findResource:
        if (offerType == OfferType.lend) return 1.0;
        if (offerType == OfferType.giveAway) return 0.95;
        if (offerType == OfferType.sell) return 0.7;
        return 0.0;
      case RequestIntent.assistance:
        if (offerType == OfferType.giveAway) return 0.8;
        if (offerType == OfferType.lend) return 0.6;
        return 0.0;
      case RequestIntent.lostItem:
        return 0.0; // Lost & Found uses its own dedicated matcher
    }
  }

  static double _scoreCategory(RequestCategory reqCat, RequestCategory offCat) {
    if (reqCat == offCat) return 1.0;
    const related = <RequestCategory, Set<RequestCategory>>{
      RequestCategory.academicEquipment: {
        RequestCategory.electronics,
        RequestCategory.booksAndNotes,
      },
      RequestCategory.electronics: {RequestCategory.academicEquipment},
      RequestCategory.booksAndNotes: {RequestCategory.academicEquipment},
      RequestCategory.furniture: {RequestCategory.hostelEssentials},
      RequestCategory.hostelEssentials: {RequestCategory.furniture},
    };
    if (related[reqCat]?.contains(offCat) == true) return 0.5;
    return 0.1;
  }

  static ({double score, bool exactMatch}) _scoreItemRelevance(
    CampusRequest request,
    MarketplaceOffer offer,
  ) {
    final reqTitle = request.title.toLowerCase().trim();
    final offTitle = offer.title.toLowerCase().trim();

    if (reqTitle.isNotEmpty &&
        (offTitle == reqTitle ||
            offTitle.contains(reqTitle) ||
            reqTitle.contains(offTitle))) {
      return (score: 1.0, exactMatch: true);
    }

    final reqTokens = _expandTokens({
      ...RequestParserService.extractKeywords(request.title),
      ...request.itemKeywords.map((e) => e.toLowerCase()),
    });
    final offTokens = _expandTokens({
      ...RequestParserService.extractKeywords(offer.title),
      ...RequestParserService.extractKeywords(offer.description),
      ...offer.keywords.map((e) => e.toLowerCase()),
    });

    if (reqTokens.isEmpty || offTokens.isEmpty) {
      return (score: 0.0, exactMatch: false);
    }

    int hits = 0;
    for (final token in reqTokens) {
      if (offTokens.contains(token)) {
        hits++;
      } else if (offTokens.any((o) => o.contains(token) || token.contains(o))) {
        hits++;
      }
    }

    final overlap = hits / math.max(1, reqTokens.length);
    return (
      score: overlap.clamp(0.0, 1.0),
      exactMatch: overlap >= 0.85,
    );
  }

  static Set<String> _expandTokens(Set<String> base) {
    final expanded = <String>{...base};
    for (final token in base) {
      final syns = _synonyms[token];
      if (syns != null) {
        expanded.addAll(syns);
      }
    }
    return expanded;
  }

  static ({double score, bool exact}) _scoreLocation(
    String reqLoc,
    String offLoc,
  ) {
    final a = reqLoc.trim().toLowerCase();
    final b = offLoc.trim().toLowerCase();
    if (a.isEmpty || b.isEmpty) return (score: 0.25, exact: false);
    if (a == b || a.contains(b) || b.contains(a)) {
      return (score: 1.0, exact: true);
    }
    final aWords = a.split(RegExp(r'\s+')).toSet();
    final bWords = b.split(RegExp(r'\s+')).toSet();
    if (aWords.intersection(bWords).isNotEmpty) {
      return (score: 0.65, exact: false);
    }
    return (score: 0.25, exact: false);
  }

  static double _scoreAvailability(
    CampusRequest request,
    MarketplaceOffer offer,
  ) {
    if (offer.availableFrom.isAfter(request.requiredBy)) {
      return 0.0;
    }
    if (offer.availableUntil != null &&
        request.returnBy != null &&
        offer.availableUntil!.isBefore(request.returnBy!)) {
      return 0.5;
    }
    return 1.0;
  }

  /// Reuses normalized keyword + location + recency scoring for Lost & Found.
  static Future<List<LostFoundMatchResult>> matchLostAndFound(
    Session session,
    LostFoundPost post,
  ) async {
    final oppositeType =
        post.type == LostFoundType.lost ? LostFoundType.found : LostFoundType.lost;
    final targetStatus = post.type == LostFoundType.lost
        ? LostFoundStatus.found
        : LostFoundStatus.lost;

    final candidates = await LostFoundPost.db.find(
      session,
      where: (t) =>
          t.campusId.equals(post.campusId) &
          t.type.equals(oppositeType) &
          t.status.equals(targetStatus) &
          t.creatorId.notEquals(post.creatorId),
    );

    final postTokens = _expandTokens({
      ...RequestParserService.extractKeywords(post.title),
      ...RequestParserService.extractKeywords(post.description),
      ...post.keywords.map((e) => e.toLowerCase()),
    });

    final results = <LostFoundMatchResult>[];
    for (final candidate in candidates) {
      final candTokens = _expandTokens({
        ...RequestParserService.extractKeywords(candidate.title),
        ...RequestParserService.extractKeywords(candidate.description),
        ...candidate.keywords.map((e) => e.toLowerCase()),
      });

      if (postTokens.isEmpty || candTokens.isEmpty) continue;
      final hits = postTokens.intersection(candTokens).length;
      final tokenScore = hits / math.max(1, postTokens.length);
      if (tokenScore < 0.25) continue;

      final loc = _scoreLocation(post.location, candidate.location);
      final daysDiff =
          (post.occurredAt.difference(candidate.occurredAt).inHours.abs()) / 24.0;
      final timeScore = daysDiff <= 2 ? 1.0 : (daysDiff <= 7 ? 0.6 : 0.2);

      final total =
          ((tokenScore * 0.65) + (loc.score * 0.20) + (timeScore * 0.15)) * 100.0;
      if (total < 35.0) continue;

      final creator = await StudentProfile.db.findById(session, candidate.creatorId);
      if (creator == null) continue;

      final reasons = <String>[
        if (tokenScore >= 0.7) 'Matching item description' else 'Shared keywords',
        if (loc.exact) 'Same campus location (${candidate.location})' else 'Same campus',
        if (daysDiff <= 2) 'Reported within 48 hours',
      ];

      results.add(
        LostFoundMatchResult(
          post: candidate,
          creator: PublicStudent(
            id: creator.id!,
            campusId: creator.campusId,
            name: creator.name,
            department: creator.department,
            year: creator.year,
            bio: creator.bio,
            avatarUrl: creator.avatarUrl,
            completedExchanges: creator.completedExchanges,
            isVerified: true,
            isDemoAccount: creator.isDemoAccount,
          ),
          score: double.parse(total.clamp(0.0, 100.0).toStringAsFixed(1)),
          reasons: reasons,
        ),
      );
    }

    results.sort((a, b) => b.score.compareTo(a.score));
    return results;
  }
}
