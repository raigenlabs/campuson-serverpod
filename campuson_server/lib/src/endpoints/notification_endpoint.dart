import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/auth_guard.dart';

class NotificationEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<List<CampusNotification>> listNotifications(
    Session session, {
    int limit = 40,
    int offset = 0,
  }) async {
    final ctx = await AuthGuard.requireVerifiedStudent(session);
    return CampusNotification.db.find(
      session,
      where: (t) => t.recipientId.equals(ctx.profile.id!),
      orderBy: (t) => t.createdAt.desc(),
      limit: limit.clamp(1, 100),
      offset: offset < 0 ? 0 : offset,
    );
  }

  Future<int> getUnreadCount(Session session) async {
    final ctx = await AuthGuard.requireVerifiedStudent(session);
    return CampusNotification.db.count(
      session,
      where: (t) =>
          t.recipientId.equals(ctx.profile.id!) & t.isRead.equals(false),
    );
  }

  Future<void> markAsRead(Session session, int notificationId) async {
    final ctx = await AuthGuard.requireVerifiedStudent(session);
    final notif = await CampusNotification.db.findById(session, notificationId);
    if (notif == null || notif.recipientId != ctx.profile.id) {
      throw StateError('Notification not found.');
    }
    notif.isRead = true;
    await CampusNotification.db.updateRow(session, notif);
  }

  Future<void> markAllAsRead(Session session) async {
    final ctx = await AuthGuard.requireVerifiedStudent(session);
    final unread = await CampusNotification.db.find(
      session,
      where: (t) =>
          t.recipientId.equals(ctx.profile.id!) & t.isRead.equals(false),
    );
    for (final n in unread) {
      n.isRead = true;
      await CampusNotification.db.updateRow(session, n);
    }
  }
}
