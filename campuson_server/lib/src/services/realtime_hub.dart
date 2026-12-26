import 'package:serverpod/serverpod.dart' hide Message;

import '../generated/protocol.dart';

/// Broadcasts campus-scoped, user-scoped, and conversation-scoped events
/// through Serverpod's native streaming message central.
class RealtimeHub {
  RealtimeHub._();

  static String campusChannel(int campusId) => 'campuson:campus:$campusId';
  static String userChannel(int studentId) => 'campuson:user:$studentId';
  static String conversationChannel(int conversationId) =>
      'campuson:conv:$conversationId';

  static Future<void> publishCampusEvent(
    Session session, {
    required int campusId,
    required String eventType,
    required int entityId,
    required String title,
    required String message,
  }) async {
    final event = RealtimeEvent(
      eventType: eventType,
      campusId: campusId,
      entityId: entityId,
      title: title,
      message: message,
      createdAt: DateTime.now().toUtc(),
    );
    await session.messages.postMessage(
      campusChannel(campusId),
      event,
    );
  }

  static Future<void> publishUserEvent(
    Session session, {
    required int studentId,
    required int campusId,
    required String eventType,
    required int entityId,
    required String title,
    required String message,
  }) async {
    final event = RealtimeEvent(
      eventType: eventType,
      campusId: campusId,
      entityId: entityId,
      title: title,
      message: message,
      createdAt: DateTime.now().toUtc(),
    );
    await session.messages.postMessage(
      userChannel(studentId),
      event,
    );
  }

  static Future<void> publishMessage(
    Session session,
    Message message,
  ) async {
    await session.messages.postMessage(
      conversationChannel(message.conversationId),
      message,
    );
  }
}
