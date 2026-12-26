import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/auth_guard.dart';
import '../services/expiration_service.dart';

class ProfileEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<StudentProfile> getMyProfile(Session session) async {
    final ctx = await AuthGuard.requireVerifiedStudent(session);
    return ctx.profile;
  }

  Future<StudentProfile> updateMyProfile(
    Session session, {
    required String name,
    required String department,
    required int year,
    String? bio,
    String? avatarUrl,
  }) async {
    final ctx = await AuthGuard.requireVerifiedStudent(session);
    final cleanName = name.trim();
    final cleanDept = department.trim();
    if (cleanName.isEmpty || cleanDept.isEmpty) {
      throw ArgumentError('Name and department cannot be empty.');
    }
    if (year < 1 || year > 8) {
      throw ArgumentError('Year must be between 1 and 8.');
    }

    final profile = ctx.profile;
    profile.name = cleanName;
    profile.department = cleanDept;
    profile.year = year;
    profile.bio = bio?.trim();
    if (avatarUrl != null && avatarUrl.trim().isNotEmpty) {
      profile.avatarUrl = avatarUrl.trim();
    }
    profile.updatedAt = DateTime.now().toUtc();
    return StudentProfile.db.updateRow(session, profile);
  }

  /// Returns a verified student's public profile ONLY if in the same campus.
  Future<PublicStudent> getPublicProfile(
    Session session,
    int studentId,
  ) async {
    final ctx = await AuthGuard.requireVerifiedStudent(session);
    final target = await StudentProfile.db.findById(session, studentId);
    if (target == null || target.campusId != ctx.campus.id) {
      throw StateError('Student not found in your campus.');
    }
    return AuthGuard.toPublicStudent(target);
  }

  /// Searchable campus directory scoped strictly to the caller's campus.
  Future<List<PublicStudent>> getCampusDirectory(
    Session session, {
    String? searchQuery,
    String? department,
    int? year,
    int limit = 50,
    int offset = 0,
  }) async {
    final ctx = await AuthGuard.requireVerifiedStudent(session);
    final students = await StudentProfile.db.find(
      session,
      where: (t) {
        var cond = t.campusId.equals(ctx.campus.id!);
        if (department != null && department.trim().isNotEmpty) {
          cond = cond & t.department.ilike('%${department.trim()}%');
        }
        if (year != null) {
          cond = cond & t.year.equals(year);
        }
        if (searchQuery != null && searchQuery.trim().isNotEmpty) {
          final q = '%${searchQuery.trim()}%';
          cond = cond & (t.name.ilike(q) | t.department.ilike(q));
        }
        return cond;
      },
      orderBy: (t) => t.name,
      limit: limit.clamp(1, 100),
      offset: offset < 0 ? 0 : offset,
    );

    return students.map((s) => AuthGuard.toPublicStudent(s)).toList();
  }

  /// Returns the home dashboard payload with real campus-scoped data.
  Future<DashboardSummary> getDashboard(Session session) async {
    final ctx = await AuthGuard.requireVerifiedStudent(session);
    final campusId = ctx.campus.id!;
    final myId = ctx.profile.id!;

    await ExpirationService.expireOverdueRequests(session, campusId: campusId);
    final now = DateTime.now().toUtc();

    final urgent = await CampusRequest.db.find(
      session,
      where: (t) =>
          t.campusId.equals(campusId) &
          (t.status.equals(RequestStatus.active) |
              t.status.equals(RequestStatus.matched)) &
          (t.expiresAt > now),
      orderBy: (t) => t.expiresAt,
      limit: 10,
    );

    final urgentDtos = <RequestWithCreator>[];
    for (final req in urgent) {
      final creator = await StudentProfile.db.findById(session, req.creatorId);
      if (creator == null) continue;
      final matchCount = await CampusMatch.db.count(
        session,
        where: (t) =>
            t.requestId.equals(req.id!) &
            (t.status.equals(MatchStatus.suggested) |
                t.status.equals(MatchStatus.accepted)),
      );
      urgentDtos.add(
        RequestWithCreator(
          request: req,
          creator: AuthGuard.toPublicStudent(creator),
          matchCount: matchCount,
        ),
      );
    }

    final myMatches = await CampusMatch.db.find(
      session,
      where: (t) =>
          t.campusId.equals(campusId) &
          (t.requesterId.equals(myId) | t.offerOwnerId.equals(myId)) &
          (t.status.equals(MatchStatus.suggested) |
              t.status.equals(MatchStatus.accepted)),
      orderBy: (t) => t.score.desc(),
      limit: 8,
    );

    final matchDtos = <MatchWithDetails>[];
    for (final m in myMatches) {
      final req = await CampusRequest.db.findById(session, m.requestId);
      final off = await MarketplaceOffer.db.findById(session, m.offerId);
      final requester = await StudentProfile.db.findById(session, m.requesterId);
      final owner = await StudentProfile.db.findById(session, m.offerOwnerId);
      if (req == null || off == null || requester == null || owner == null) {
        continue;
      }
      if (req.status == RequestStatus.expired ||
          req.status == RequestStatus.cancelled) {
        continue;
      }
      matchDtos.add(
        MatchWithDetails(
          match: m,
          request: req,
          offer: off,
          requester: AuthGuard.toPublicStudent(requester),
          offerOwner: AuthGuard.toPublicStudent(owner),
        ),
      );
    }

    final offers = await MarketplaceOffer.db.find(
      session,
      where: (t) =>
          t.campusId.equals(campusId) & t.status.equals(OfferStatus.available),
      orderBy: (t) => t.createdAt.desc(),
      limit: 8,
    );
    final offerDtos = <OfferWithOwner>[];
    for (final off in offers) {
      final owner = await StudentProfile.db.findById(session, off.ownerId);
      if (owner == null) continue;
      offerDtos.add(
        OfferWithOwner(
          offer: off,
          owner: AuthGuard.toPublicStudent(owner),
        ),
      );
    }

    final lostFound = await LostFoundPost.db.find(
      session,
      where: (t) =>
          t.campusId.equals(campusId) &
          (t.status.equals(LostFoundStatus.lost) |
              t.status.equals(LostFoundStatus.found)),
      orderBy: (t) => t.createdAt.desc(),
      limit: 5,
    );

    final unreadNotifs = await CampusNotification.db.count(
      session,
      where: (t) => t.recipientId.equals(myId) & t.isRead.equals(false),
    );

    final memberRows = await ConversationMember.db.find(
      session,
      where: (t) => t.studentId.equals(myId) & (t.unreadCount > 0),
    );
    final unreadMsgs = memberRows.fold<int>(0, (sum, m) => sum + m.unreadCount);

    return DashboardSummary(
      campus: ctx.campus,
      profile: ctx.profile,
      urgentRequests: urgentDtos,
      smartMatches: matchDtos,
      marketplaceHighlights: offerDtos,
      recentLostFound: lostFound,
      unreadNotificationsCount: unreadNotifs,
      unreadMessagesCount: unreadMsgs,
    );
  }
}
