import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Shared conversation creation and message helper.
class MessagingService {
  MessagingService._();

  /// Ensures a unique conversation between [studentAId] and [studentBId]
  /// within [campusId], preventing duplicate pairs.
  static Future<Conversation> getOrCreateConversation(
    Session session, {
    required int campusId,
    required int studentAId,
    required int studentBId,
    String? contextType,
    int? contextEntityId,
    String? contextTitle,
  }) async {
    if (studentAId == studentBId) {
      throw ArgumentError('Cannot create a conversation with yourself.');
    }

    final first = studentAId < studentBId ? studentAId : studentBId;
    final second = studentAId < studentBId ? studentBId : studentAId;
    final now = DateTime.now().toUtc();

    final existing = await Conversation.db.findFirstRow(
      session,
      where: (t) =>
          t.campusId.equals(campusId) &
          t.participantOneId.equals(first) &
          t.participantTwoId.equals(second),
    );
    if (existing != null) {
      if (contextTitle != null && contextTitle.isNotEmpty) {
        existing.contextType = contextType;
        existing.contextEntityId = contextEntityId;
        existing.contextTitle = contextTitle;
        await Conversation.db.updateRow(session, existing);
      }
      return existing;
    }

    final created = await Conversation.db.insertRow(
      session,
      Conversation(
        campusId: campusId,
        participantOneId: first,
        participantTwoId: second,
        contextType: contextType,
        contextEntityId: contextEntityId,
        contextTitle: contextTitle,
        lastMessageText: null,
        lastMessageAt: now,
        createdAt: now,
      ),
    );

    await ConversationMember.db.insertRow(
      session,
      ConversationMember(
        conversationId: created.id!,
        studentId: first,
        unreadCount: 0,
        lastReadAt: now,
      ),
    );
    await ConversationMember.db.insertRow(
      session,
      ConversationMember(
        conversationId: created.id!,
        studentId: second,
        unreadCount: 0,
        lastReadAt: now,
      ),
    );

    return created;
  }
}
