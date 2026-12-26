import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'realtime_hub.dart';

/// Server-authoritative expiration service for Flash Requests.
class ExpirationService {
  ExpirationService._();

  /// Expires all overdue requests (either globally or scoped to a campus).
  static Future<int> expireOverdueRequests(
    Session session, {
    int? campusId,
  }) async {
    final now = DateTime.now().toUtc();
    final overdue = await CampusRequest.db.find(
      session,
      where: (t) {
        var condition =
            (t.status.equals(RequestStatus.active) |
                t.status.equals(RequestStatus.matched)) &
            (t.expiresAt <= now);
        if (campusId != null) {
          condition = condition & t.campusId.equals(campusId);
        }
        return condition;
      },
    );

    if (overdue.isEmpty) return 0;

    for (final req in overdue) {
      req.status = RequestStatus.expired;
      req.updatedAt = now;
      await CampusRequest.db.updateRow(session, req);

      // Decline any remaining suggested matches for the expired request
      final pendingMatches = await CampusMatch.db.find(
        session,
        where: (t) =>
            t.requestId.equals(req.id!) &
            t.status.equals(MatchStatus.suggested),
      );
      for (final m in pendingMatches) {
        m.status = MatchStatus.cancelled;
        m.updatedAt = now;
        await CampusMatch.db.updateRow(session, m);
      }

      await CampusNotification.db.insertRow(
        session,
        CampusNotification(
          recipientId: req.creatorId,
          campusId: req.campusId,
          type: NotificationType.requestExpired,
          title: 'Flash Request expired',
          body: 'Your request "${req.title}" reached its deadline.',
          relatedEntityType: 'request',
          relatedEntityId: req.id!,
          isRead: false,
          createdAt: now,
        ),
      );

      await RealtimeHub.publishCampusEvent(
        session,
        campusId: req.campusId,
        eventType: 'request.expired',
        entityId: req.id!,
        title: 'Request Expired',
        message: '"${req.title}" has expired.',
      );
    }

    return overdue.length;
  }
}
