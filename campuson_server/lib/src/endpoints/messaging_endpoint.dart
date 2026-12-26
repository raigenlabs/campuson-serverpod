import 'package:serverpod/serverpod.dart' hide Message;

import '../generated/protocol.dart';
import '../services/auth_guard.dart';
import '../services/messaging_service.dart';
import '../services/realtime_hub.dart';

class MessagingEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Opens or creates a 1:1 conversation with another verified student in the same campus.
  Future<ConversationSummary> openConversation(
    Session session, {
    required int otherStudentId,
    String? contextType,
    int? contextEntityId,
    String? contextTitle,
  }) async {
    final ctx = await AuthGuard.requireVerifiedStudent(session);
    final other = await StudentProfile.db.findById(session, otherStudentId);
    if (other == null || other.campusId != ctx.campus.id) {
      throw StateError('Student not found in your campus.');
    }

    final conv = await MessagingService.getOrCreateConversation(
      session,
      campusId: ctx.campus.id!,
      studentAId: ctx.profile.id!,
      studentBId: otherStudentId,
      contextType: contextType,
      contextEntityId: contextEntityId,
      contextTitle: contextTitle,
    );

    final member = await ConversationMember.db.findFirstRow(
      session,
      where: (t) =>
          t.conversationId.equals(conv.id!) &
          t.studentId.equals(ctx.profile.id!),
    );

    return ConversationSummary(
      conversation: conv,
      otherStudent: AuthGuard.toPublicStudent(other),
      unreadCount: member?.unreadCount ?? 0,
    );
  }

  /// Lists conversations for the authenticated student.
  Future<List<ConversationSummary>> listConversations(Session session) async {
    final ctx = await AuthGuard.requireVerifiedStudent(session);
    final myId = ctx.profile.id!;

    final conversations = await Conversation.db.find(
      session,
      where: (t) =>
          t.campusId.equals(ctx.campus.id!) &
          (t.participantOneId.equals(myId) | t.participantTwoId.equals(myId)),
      orderBy: (t) => t.lastMessageAt.desc(),
    );

    final result = <ConversationSummary>[];
    for (final conv in conversations) {
      final otherId = conv.participantOneId == myId
          ? conv.participantTwoId
          : conv.participantOneId;
      final other = await StudentProfile.db.findById(session, otherId);
      if (other == null) continue;

      final member = await ConversationMember.db.findFirstRow(
        session,
        where: (t) =>
            t.conversationId.equals(conv.id!) & t.studentId.equals(myId),
      );

      result.add(
        ConversationSummary(
          conversation: conv,
          otherStudent: AuthGuard.toPublicStudent(other),
          unreadCount: member?.unreadCount ?? 0,
        ),
      );
    }
    return result;
  }

  /// Paginated message history; strictly verifies participant membership.
  Future<List<Message>> getMessages(
    Session session,
    int conversationId, {
    int limit = 50,
    int offset = 0,
  }) async {
    final ctx = await AuthGuard.requireVerifiedStudent(session);
    final conv = await _requireParticipant(session, conversationId, ctx);

    final messages = await Message.db.find(
      session,
      where: (t) => t.conversationId.equals(conv.id!),
      orderBy: (t) => t.createdAt.desc(),
      limit: limit.clamp(1, 100),
      offset: offset < 0 ? 0 : offset,
    );
    return messages.reversed.toList();
  }

  /// Sends a persistent message and broadcasts it in real time.
  Future<Message> sendMessage(
    Session session, {
    required int conversationId,
    required String text,
  }) async {
    final ctx = await AuthGuard.requireVerifiedStudent(session);
    final cleanText = text.trim();
    if (cleanText.isEmpty) {
      throw ArgumentError('Message text cannot be empty.');
    }

    final conv = await _requireParticipant(session, conversationId, ctx);
    final myId = ctx.profile.id!;
    final otherId = conv.participantOneId == myId
        ? conv.participantTwoId
        : conv.participantOneId;
    final now = DateTime.now().toUtc();

    final msg = await Message.db.insertRow(
      session,
      Message(
        conversationId: conv.id!,
        senderId: myId,
        text: cleanText,
        createdAt: now,
      ),
    );

    conv.lastMessageText = cleanText;
    conv.lastMessageAt = now;
    await Conversation.db.updateRow(session, conv);

    // Increment unread count for recipient
    final otherMember = await ConversationMember.db.findFirstRow(
      session,
      where: (t) =>
          t.conversationId.equals(conv.id!) & t.studentId.equals(otherId),
    );
    if (otherMember != null) {
      otherMember.unreadCount += 1;
      await ConversationMember.db.updateRow(session, otherMember);
    }

    await CampusNotification.db.insertRow(
      session,
      CampusNotification(
        recipientId: otherId,
        campusId: ctx.campus.id!,
        type: NotificationType.newMessage,
        title: 'New message from ${ctx.profile.name}',
        body: cleanText.length > 80
            ? '${cleanText.substring(0, 80)}...'
            : cleanText,
        relatedEntityType: 'conversation',
        relatedEntityId: conv.id!,
        isRead: false,
        createdAt: now,
      ),
    );

    await RealtimeHub.publishMessage(session, msg);
    await RealtimeHub.publishUserEvent(
      session,
      studentId: otherId,
      campusId: ctx.campus.id!,
      eventType: 'message.new',
      entityId: conv.id!,
      title: ctx.profile.name,
      message: cleanText,
    );

    return msg;
  }

  Future<void> markConversationRead(
    Session session,
    int conversationId,
  ) async {
    final ctx = await AuthGuard.requireVerifiedStudent(session);
    await _requireParticipant(session, conversationId, ctx);

    final member = await ConversationMember.db.findFirstRow(
      session,
      where: (t) =>
          t.conversationId.equals(conversationId) &
          t.studentId.equals(ctx.profile.id!),
    );
    if (member != null) {
      member.unreadCount = 0;
      member.lastReadAt = DateTime.now().toUtc();
      await ConversationMember.db.updateRow(session, member);
    }
  }

  /// Real-time Serverpod stream of incoming messages for a conversation.
  Stream<Message> subscribeConversation(
    Session session,
    int conversationId,
  ) async* {
    final ctx = await AuthGuard.requireVerifiedStudent(session);
    await _requireParticipant(session, conversationId, ctx);
    yield* session.messages.createStream<Message>(
      RealtimeHub.conversationChannel(conversationId),
    );
  }

  Future<Conversation> _requireParticipant(
    Session session,
    int conversationId,
    VerifiedStudentContext ctx,
  ) async {
    final conv = await Conversation.db.findById(session, conversationId);
    if (conv == null || conv.campusId != ctx.campus.id) {
      throw StateError('Conversation not found.');
    }
    final myId = ctx.profile.id!;
    if (conv.participantOneId != myId && conv.participantTwoId != myId) {
      throw StateError('Access denied: you are not a participant.');
    }
    return conv;
  }
}
