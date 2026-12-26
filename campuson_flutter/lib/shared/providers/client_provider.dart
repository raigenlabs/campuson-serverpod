import 'dart:async';

import 'package:campuson_client/campuson_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

import '../../client.dart';

/// Provides the global Serverpod [Client].
final serverpodClientProvider = Provider<Client>((ref) => client);

/// Theme mode state (light / dark / system).
final themeModeProvider = StateProvider<ThemeMode>((ref) => ThemeMode.system);

/// Reactive authentication state driven by Serverpod's authInfoListenable.
final authStateProvider = StateNotifierProvider<AuthStateNotifier, bool>((ref) {
  return AuthStateNotifier(ref.watch(serverpodClientProvider));
});

class AuthStateNotifier extends StateNotifier<bool> {
  AuthStateNotifier(this._client) : super(_client.auth.isAuthenticated) {
    _client.auth.authInfoListenable.addListener(_onAuthChanged);
  }

  final Client _client;

  void _onAuthChanged() {
    state = _client.auth.isAuthenticated;
  }

  Future<void> signOut() async {
    await _client.auth.signOutDevice();
  }

  @override
  void dispose() {
    _client.auth.authInfoListenable.removeListener(_onAuthChanged);
    super.dispose();
  }
}

/// Fetches the current student's onboarding status (null if not yet verified in a campus).
final onboardingProfileProvider = FutureProvider<StudentProfile?>((ref) async {
  final isAuthed = ref.watch(authStateProvider);
  if (!isAuthed) return null;
  final api = ref.watch(serverpodClientProvider);
  return api.campus.getMyOnboardingStatus();
});

/// Fetches the Campus Home Dashboard payload.
final dashboardProvider = FutureProvider<DashboardSummary>((ref) async {
  final api = ref.watch(serverpodClientProvider);
  return api.profile.getDashboard();
});

/// Streams real-time campus and user events, invalidating relevant providers
/// automatically so the UI updates without manual refresh.
final realtimeEventsProvider = StreamProvider<RealtimeEvent>((ref) {
  final isAuthed = ref.watch(authStateProvider);
  final profileAsync = ref.watch(onboardingProfileProvider);
  final profile = profileAsync.valueOrNull;

  if (!isAuthed || profile == null || profile.campusId == null) {
    return const Stream.empty();
  }

  final api = ref.watch(serverpodClientProvider);
  final controller = StreamController<RealtimeEvent>.broadcast();
  StreamSubscription<RealtimeEvent>? campusSub;
  StreamSubscription<RealtimeEvent>? userSub;
  var closed = false;

  void handleEvent(RealtimeEvent event) {
    if (!closed) controller.add(event);
    ref.invalidate(dashboardProvider);
    if (event.eventType.startsWith('request.')) {
      ref.invalidate(requestsFeedProvider);
    }
    if (event.eventType.startsWith('offer.')) {
      ref.invalidate(marketplaceFeedProvider);
    }
    if (event.eventType.startsWith('match.') ||
        event.eventType.startsWith('message.')) {
      ref.invalidate(notificationsProvider);
      ref.invalidate(conversationsProvider);
    }
  }

  void connect() {
    if (closed) return;
    campusSub = api.realtime.subscribeCampusEvents().listen(
          handleEvent,
          onError: (_) {
            if (!closed) {
              Future.delayed(const Duration(seconds: 3), connect);
            }
          },
        );
    userSub = api.realtime.subscribeUserEvents().listen(
          handleEvent,
          onError: (_) {},
        );
  }

  connect();

  ref.onDispose(() {
    closed = true;
    campusSub?.cancel();
    userSub?.cancel();
    controller.close();
  });

  return controller.stream;
});

final requestsFeedProvider =
    FutureProvider.autoDispose<List<RequestWithCreator>>((ref) async {
  final api = ref.watch(serverpodClientProvider);
  return api.request.listRequests(
    includeInactive: false,
    onlyMine: false,
    limit: 30,
    offset: 0,
  );
});

final marketplaceFeedProvider =
    FutureProvider.autoDispose<List<OfferWithOwner>>((ref) async {
  final api = ref.watch(serverpodClientProvider);
  return api.marketplace.listOffers(
    availableOnly: true,
    onlyMine: false,
    limit: 40,
    offset: 0,
  );
});

final conversationsProvider =
    FutureProvider.autoDispose<List<ConversationSummary>>((ref) async {
  final api = ref.watch(serverpodClientProvider);
  return api.messaging.listConversations();
});

final notificationsProvider =
    FutureProvider.autoDispose<List<CampusNotification>>((ref) async {
  final api = ref.watch(serverpodClientProvider);
  return api.notification.listNotifications(limit: 40, offset: 0);
});
