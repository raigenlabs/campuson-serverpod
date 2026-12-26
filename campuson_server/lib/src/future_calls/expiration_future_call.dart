import 'package:serverpod/serverpod.dart';

import '../services/expiration_service.dart';

/// Serverpod FutureCall that automatically expires requests at their deadline.
class ExpirationFutureCall extends FutureCall {
  Future<void> expireCheck(Session session, int campusId) async {
    await ExpirationService.expireOverdueRequests(
      session,
      campusId: campusId,
    );
  }
}
