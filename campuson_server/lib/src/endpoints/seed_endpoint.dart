import 'package:serverpod/serverpod.dart';

import '../services/seed_service.dart';

class SeedEndpoint extends Endpoint {
  @override
  bool get requireLogin => false;

  /// Development/demo-only endpoint to seed realistic campus data if empty.
  Future<Map<String, int>> seedDemoData(Session session) async {
    return SeedService.seedIfEmpty(session);
  }
}
