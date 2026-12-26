import 'package:campuson/features/onboarding/onboarding_screen.dart';
import 'package:campuson/shared/design_system/app_theme.dart';
import 'package:campuson/shared/widgets/countdown_badge.dart';
import 'package:campuson/shared/widgets/empty_state.dart';
import 'package:campuson/shared/widgets/marketplace_card.dart';
import 'package:campuson/shared/widgets/responsive_layout.dart';
import 'package:campuson/shared/widgets/smart_match_card.dart';
import 'package:campuson_client/campuson_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('CountdownBadge shows active timer and EXPIRED state', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: Scaffold(
          body: Column(
            children: [
              CountdownBadge(
                expiresAt: DateTime.now().add(const Duration(minutes: 25)),
              ),
              CountdownBadge(
                expiresAt: DateTime.now().subtract(const Duration(minutes: 5)),
              ),
            ],
          ),
        ),
      ),
    );

    expect(find.text('EXPIRED'), findsOneWidget);
    expect(find.byIcon(Icons.bolt_rounded), findsOneWidget);
  });

  testWidgets('SmartMatchCard renders match score, reasons, and accept action',
      (tester) async {
    final now = DateTime.now().toUtc();
    var acceptedTapped = false;

    final details = MatchWithDetails(
      match: CampusMatch(
        id: 1,
        campusId: 1,
        requestId: 10,
        offerId: 20,
        offerOwnerId: 2,
        requesterId: 1,
        score: 92.0,
        matchReasons: ['Exact item match', 'Available for borrowing'],
        status: MatchStatus.suggested,
        createdAt: now,
        updatedAt: now,
      ),
      request: CampusRequest(
        id: 10,
        campusId: 1,
        creatorId: 1,
        title: 'Scientific Calculator',
        description: 'Need near Mechanical Block',
        category: RequestCategory.academicEquipment,
        intent: RequestIntent.borrow,
        itemKeywords: ['calculator'],
        location: 'Mechanical Block',
        urgency: UrgencyLevel.critical,
        requiredBy: now.add(const Duration(minutes: 30)),
        expiresAt: now.add(const Duration(minutes: 30)),
        status: RequestStatus.matched,
        isSeeded: false,
        createdAt: now,
        updatedAt: now,
      ),
      offer: MarketplaceOffer(
        id: 20,
        campusId: 1,
        ownerId: 2,
        title: 'Casio fx-991EX',
        description: 'Available to lend',
        category: RequestCategory.academicEquipment,
        offerType: OfferType.lend,
        condition: ItemCondition.likeNew,
        location: 'Mechanical Block',
        keywords: ['calculator'],
        availableFrom: now,
        status: OfferStatus.available,
        isSeeded: false,
        createdAt: now,
        updatedAt: now,
      ),
      requester: PublicStudent(
        id: 1,
        campusId: 1,
        name: 'Arjun Mehta',
        department: 'Mechanical Engineering',
        year: 3,
        completedExchanges: 2,
        isVerified: true,
        isDemoAccount: true,
      ),
      offerOwner: PublicStudent(
        id: 2,
        campusId: 1,
        name: 'Priya Sharma',
        department: 'Electrical Engineering',
        year: 3,
        completedExchanges: 4,
        isVerified: true,
        isDemoAccount: true,
      ),
    );

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: Scaffold(
          body: SmartMatchCard(
            details: details,
            currentStudentId: 2,
            onAccept: () => acceptedTapped = true,
          ),
        ),
      ),
    );

    expect(find.text('92% MATCH'), findsOneWidget);
    expect(find.text('Casio fx-991EX'), findsOneWidget);
    expect(find.text('Exact item match'), findsOneWidget);
    expect(find.text('Accept & Connect'), findsOneWidget);

    await tester.tap(find.text('Accept & Connect'));
    expect(acceptedTapped, isTrue);
  });

  testWidgets('MarketplaceCard and EmptyStateView render cleanly', (
    tester,
  ) async {
    final now = DateTime.now().toUtc();
    var actionCalled = false;

    final item = OfferWithOwner(
      offer: MarketplaceOffer(
        id: 1,
        campusId: 1,
        ownerId: 1,
        title: 'Hostel Study Chair',
        description: 'Mesh back chair',
        category: RequestCategory.furniture,
        offerType: OfferType.sell,
        price: 1200,
        condition: ItemCondition.good,
        location: 'Karakoram Hostel',
        keywords: ['chair'],
        availableFrom: now,
        status: OfferStatus.available,
        isSeeded: false,
        createdAt: now,
        updatedAt: now,
      ),
      owner: PublicStudent(
        id: 1,
        campusId: 1,
        name: 'Vikram Nair',
        department: 'Mechanical Engineering',
        year: 4,
        completedExchanges: 3,
        isVerified: true,
        isDemoAccount: false,
      ),
    );

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: Scaffold(
          body: Column(
            children: [
              MarketplaceCard(item: item, onTap: () {}),
              EmptyStateView(
                icon: Icons.bolt_rounded,
                title: 'Nothing here',
                subtitle: 'Create something',
                actionLabel: 'Create',
                onAction: () => actionCalled = true,
              ),
            ],
          ),
        ),
      ),
    );

    expect(find.text('Hostel Study Chair'), findsOneWidget);
    expect(find.text('₹1200'), findsOneWidget);
    await tester.tap(find.text('Create'));
    expect(actionCalled, isTrue);
  });

  test('responsiveColumnCount scales across mobile, tablet, and desktop', () {
    expect(responsiveColumnCount(375), 1);
    expect(responsiveColumnCount(390), 1);
    expect(responsiveColumnCount(430), 1);
    expect(responsiveColumnCount(768), 2);
    expect(responsiveColumnCount(1024), 3);
    expect(responsiveColumnCount(1280), 4);
    expect(responsiveColumnCount(1440, largeDesktop: 5), 5);
    expect(responsiveColumnCount(1920, largeDesktop: 5), 5);
  });

  testWidgets('OnboardingScreen constrains button width on 1440px desktop', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1440, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          theme: AppTheme.light(),
          home: const OnboardingScreen(),
        ),
      ),
    );

    final buttonSize = tester.getSize(find.widgetWithText(FilledButton, 'Get Started'));
    expect(buttonSize.width, lessThan(260));
    expect(find.text('Built for Verified Campuses'), findsOneWidget);
  });

  testWidgets('OnboardingScreen preserves full-width button on 375px mobile', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(375, 812);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          theme: AppTheme.light(),
          home: const OnboardingScreen(),
        ),
      ),
    );

    final buttonSize = tester.getSize(find.widgetWithText(FilledButton, 'Get Started'));
    expect(buttonSize.width, greaterThan(300));
    expect(find.text('Built for Verified Campuses'), findsNothing);
  });
}
