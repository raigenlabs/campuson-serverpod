import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/auth_guard.dart';
import '../services/matching_engine.dart';
import '../services/realtime_hub.dart';
import '../services/request_parser_service.dart';

class MarketplaceEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<OfferWithOwner> createOffer(
    Session session, {
    required String title,
    required String description,
    required RequestCategory category,
    required OfferType offerType,
    double? price,
    required ItemCondition condition,
    required String location,
    List<String>? keywords,
    DateTime? availableFrom,
    DateTime? availableUntil,
    String? imageUrl,
  }) async {
    final ctx = await AuthGuard.requireVerifiedStudent(session);
    final cleanTitle = title.trim();
    final cleanDesc = description.trim();
    final cleanLoc = location.trim();
    if (cleanTitle.isEmpty || cleanDesc.isEmpty || cleanLoc.isEmpty) {
      throw ArgumentError('Title, description, and location are required.');
    }
    if (offerType == OfferType.sell && (price == null || price < 0)) {
      throw ArgumentError('Valid price is required for items for sale.');
    }

    final now = DateTime.now().toUtc();
    final cleanKeywords = (keywords ?? const <String>[])
        .map((k) => k.trim().toLowerCase())
        .where((k) => k.isNotEmpty)
        .toSet()
        .toList();
    if (cleanKeywords.isEmpty) {
      cleanKeywords.addAll(
        RequestParserService.extractKeywords('$cleanTitle $cleanDesc'),
      );
    }

    final offer = await MarketplaceOffer.db.insertRow(
      session,
      MarketplaceOffer(
        campusId: ctx.campus.id!,
        ownerId: ctx.profile.id!,
        title: cleanTitle,
        description: cleanDesc,
        category: category,
        offerType: offerType,
        price: offerType == OfferType.sell ? price : null,
        condition: condition,
        location: cleanLoc,
        keywords: cleanKeywords,
        availableFrom: (availableFrom ?? now).toUtc(),
        availableUntil: availableUntil?.toUtc(),
        imageUrl: imageUrl?.trim(),
        status: OfferStatus.available,
        isSeeded: false,
        createdAt: now,
        updatedAt: now,
      ),
    );

    // Re-evaluate active requests for potential new matches
    await MatchingEngine.evaluateMatchesForOffer(session, offer);

    await RealtimeHub.publishCampusEvent(
      session,
      campusId: ctx.campus.id!,
      eventType: 'offer.created',
      entityId: offer.id!,
      title: 'New Campus Listing',
      message: '${ctx.profile.name} listed "${offer.title}".',
    );

    return OfferWithOwner(
      offer: offer,
      owner: AuthGuard.toPublicStudent(ctx.profile),
    );
  }

  Future<MarketplaceOffer> updateOffer(
    Session session, {
    required int offerId,
    required String title,
    required String description,
    required RequestCategory category,
    required OfferType offerType,
    double? price,
    required ItemCondition condition,
    required String location,
    OfferStatus? status,
    String? imageUrl,
  }) async {
    final ctx = await AuthGuard.requireVerifiedStudent(session);
    final offer = await MarketplaceOffer.db.findById(session, offerId);
    if (offer == null || offer.campusId != ctx.campus.id) {
      throw StateError('Listing not found in your campus.');
    }
    if (offer.ownerId != ctx.profile.id) {
      throw StateError('Only the owner can edit this listing.');
    }

    offer.title = title.trim();
    offer.description = description.trim();
    offer.category = category;
    offer.offerType = offerType;
    offer.price = offerType == OfferType.sell ? price : null;
    offer.condition = condition;
    offer.location = location.trim();
    if (status != null) offer.status = status;
    if (imageUrl != null) offer.imageUrl = imageUrl.trim();
    offer.keywords = RequestParserService.extractKeywords(
      '${offer.title} ${offer.description}',
    );
    offer.updatedAt = DateTime.now().toUtc();

    final updated = await MarketplaceOffer.db.updateRow(session, offer);
    if (updated.status == OfferStatus.available) {
      await MatchingEngine.evaluateMatchesForOffer(session, updated);
    }
    return updated;
  }

  Future<MarketplaceOffer> markUnavailable(
    Session session,
    int offerId, {
    bool archive = false,
  }) async {
    final ctx = await AuthGuard.requireVerifiedStudent(session);
    final offer = await MarketplaceOffer.db.findById(session, offerId);
    if (offer == null || offer.campusId != ctx.campus.id) {
      throw StateError('Listing not found.');
    }
    if (offer.ownerId != ctx.profile.id) {
      throw StateError('Only the owner can update this listing.');
    }

    offer.status = archive ? OfferStatus.archived : OfferStatus.completed;
    offer.updatedAt = DateTime.now().toUtc();
    return MarketplaceOffer.db.updateRow(session, offer);
  }

  Future<List<OfferWithOwner>> listOffers(
    Session session, {
    RequestCategory? category,
    OfferType? offerType,
    String? searchQuery,
    double? maxPrice,
    bool availableOnly = true,
    bool onlyMine = false,
    int limit = 40,
    int offset = 0,
  }) async {
    final ctx = await AuthGuard.requireVerifiedStudent(session);
    final rows = await MarketplaceOffer.db.find(
      session,
      where: (t) {
        var cond = t.campusId.equals(ctx.campus.id!);
        if (onlyMine) {
          cond = cond & t.ownerId.equals(ctx.profile.id!);
        } else if (availableOnly) {
          cond = cond & t.status.equals(OfferStatus.available);
        } else {
          cond = cond & t.status.notEquals(OfferStatus.archived);
        }
        if (category != null) {
          cond = cond & t.category.equals(category);
        }
        if (offerType != null) {
          cond = cond & t.offerType.equals(offerType);
        }
        if (maxPrice != null) {
          cond = cond & (t.price <= maxPrice);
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

    final result = <OfferWithOwner>[];
    for (final offer in rows) {
      final owner = await StudentProfile.db.findById(session, offer.ownerId);
      if (owner == null) continue;
      result.add(
        OfferWithOwner(
          offer: offer,
          owner: AuthGuard.toPublicStudent(owner),
        ),
      );
    }
    return result;
  }

  Future<OfferWithOwner> getOfferDetails(
    Session session,
    int offerId,
  ) async {
    final ctx = await AuthGuard.requireVerifiedStudent(session);
    final offer = await MarketplaceOffer.db.findById(session, offerId);
    if (offer == null || offer.campusId != ctx.campus.id) {
      throw StateError('Listing not found in your campus.');
    }
    final owner = await StudentProfile.db.findById(session, offer.ownerId);
    if (owner == null) {
      throw StateError('Owner profile not found.');
    }
    return OfferWithOwner(
      offer: offer,
      owner: AuthGuard.toPublicStudent(owner),
    );
  }
}
