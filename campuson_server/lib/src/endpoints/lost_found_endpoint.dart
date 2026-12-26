import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/auth_guard.dart';
import '../services/matching_engine.dart';
import '../services/realtime_hub.dart';
import '../services/request_parser_service.dart';

class LostFoundEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<LostFoundPost> createPost(
    Session session, {
    required LostFoundType type,
    required String title,
    required String description,
    required String location,
    DateTime? occurredAt,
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
    final post = await LostFoundPost.db.insertRow(
      session,
      LostFoundPost(
        campusId: ctx.campus.id!,
        creatorId: ctx.profile.id!,
        type: type,
        title: cleanTitle,
        description: cleanDesc,
        location: cleanLoc,
        occurredAt: (occurredAt ?? now).toUtc(),
        keywords: RequestParserService.extractKeywords('$cleanTitle $cleanDesc'),
        imageUrl: imageUrl?.trim(),
        status: type == LostFoundType.lost
            ? LostFoundStatus.lost
            : LostFoundStatus.found,
        isSeeded: false,
        createdAt: now,
        updatedAt: now,
      ),
    );

    // Check for matching opposite-type posts
    final matches = await MatchingEngine.matchLostAndFound(session, post);
    for (final match in matches.take(3)) {
      await CampusNotification.db.insertRow(
        session,
        CampusNotification(
          recipientId: match.post.creatorId,
          campusId: ctx.campus.id!,
          type: NotificationType.lostFoundMatch,
          title: 'Possible Lost & Found match (${match.score.round()}%)',
          body:
              '"${post.title}" near ${post.location} may match "${match.post.title}".',
          relatedEntityType: 'lostFound',
          relatedEntityId: post.id!,
          isRead: false,
          createdAt: now,
        ),
      );
    }

    await RealtimeHub.publishCampusEvent(
      session,
      campusId: ctx.campus.id!,
      eventType: 'lostFound.created',
      entityId: post.id!,
      title: type == LostFoundType.lost ? 'Lost Item' : 'Found Item',
      message: '${post.title} near ${post.location}',
    );

    return post;
  }

  Future<List<LostFoundPost>> listPosts(
    Session session, {
    LostFoundType? type,
    String? searchQuery,
    int limit = 40,
    int offset = 0,
  }) async {
    final ctx = await AuthGuard.requireVerifiedStudent(session);
    return LostFoundPost.db.find(
      session,
      where: (t) {
        var cond = t.campusId.equals(ctx.campus.id!);
        if (type != null) {
          cond = cond & t.type.equals(type);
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
  }

  Future<LostFoundPost> updateStatus(
    Session session, {
    required int postId,
    required LostFoundStatus status,
  }) async {
    final ctx = await AuthGuard.requireVerifiedStudent(session);
    final post = await LostFoundPost.db.findById(session, postId);
    if (post == null || post.campusId != ctx.campus.id) {
      throw StateError('Post not found.');
    }
    if (post.creatorId != ctx.profile.id) {
      throw StateError('Only the creator can update this post.');
    }
    post.status = status;
    post.updatedAt = DateTime.now().toUtc();
    return LostFoundPost.db.updateRow(session, post);
  }

  Future<List<LostFoundMatchResult>> findMatches(
    Session session,
    int postId,
  ) async {
    final ctx = await AuthGuard.requireVerifiedStudent(session);
    final post = await LostFoundPost.db.findById(session, postId);
    if (post == null || post.campusId != ctx.campus.id) {
      throw StateError('Post not found.');
    }
    return MatchingEngine.matchLostAndFound(session, post);
  }
}
