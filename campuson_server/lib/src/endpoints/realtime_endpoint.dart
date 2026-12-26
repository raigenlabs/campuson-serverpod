import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/auth_guard.dart';
import '../services/realtime_hub.dart';

class RealtimeEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Streams campus-wide live events (new requests, status updates, listings).
  Stream<RealtimeEvent> subscribeCampusEvents(Session session) async* {
    final ctx = await AuthGuard.requireVerifiedStudent(session);
    yield* session.messages.createStream<RealtimeEvent>(
      RealtimeHub.campusChannel(ctx.campus.id!),
    );
  }

  /// Streams user-specific live events (match alerts, acceptances, messages).
  Stream<RealtimeEvent> subscribeUserEvents(Session session) async* {
    final ctx = await AuthGuard.requireVerifiedStudent(session);
    yield* session.messages.createStream<RealtimeEvent>(
      RealtimeHub.userChannel(ctx.profile.id!),
    );
  }
}
