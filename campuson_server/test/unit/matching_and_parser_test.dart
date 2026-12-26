import 'package:campuson_server/src/generated/protocol.dart';
import 'package:campuson_server/src/services/matching_engine.dart';
import 'package:campuson_server/src/services/request_parser_service.dart';
import 'package:test/test.dart';

void main() {
  group('Deterministic RequestParserService', () {
    test('extracts item, borrow intent, location, and 30m deadline', () {
      final parsed = RequestParserService.parseDeterministically(
        rawText:
            'Need a scientific calculator near the Mechanical Block in the next 30 minutes. Can return it by 4 PM.',
        campusLocations: ['Mechanical Block', 'Central Library'],
      );

      expect(parsed.usedAi, isFalse);
      expect(parsed.intent, RequestIntent.borrow);
      expect(parsed.category, RequestCategory.academicEquipment);
      expect(parsed.location, 'Mechanical Block');
      expect(parsed.requiredInMinutes, 30);
      expect(parsed.urgency, UrgencyLevel.critical);
      expect(parsed.itemKeywords, contains('calculator'));
    });

    test('detects buy intent for furniture', () {
      final parsed = RequestParserService.parseDeterministically(
        rawText: 'Looking to buy a study chair near Karakoram Hostel today.',
        campusLocations: ['Karakoram Hostel'],
      );

      expect(parsed.intent, RequestIntent.buy);
      expect(parsed.category, RequestCategory.furniture);
      expect(parsed.location, 'Karakoram Hostel');
    });
  });

  group('Smart Campus MatchingEngine', () {
    final now = DateTime.now().toUtc();

    final calcRequest = CampusRequest(
      campusId: 1,
      creatorId: 10,
      title: 'Scientific Calculator',
      description: 'Need a scientific calculator near Mechanical Block',
      category: RequestCategory.academicEquipment,
      intent: RequestIntent.borrow,
      itemKeywords: ['scientific', 'calculator'],
      location: 'Mechanical Block',
      urgency: UrgencyLevel.critical,
      requiredBy: now.add(const Duration(minutes: 30)),
      expiresAt: now.add(const Duration(minutes: 30)),
      status: RequestStatus.active,
      isSeeded: false,
      createdAt: now,
      updatedAt: now,
    );

    test('scores exact lendable match highly with clear reasons', () {
      final offer = MarketplaceOffer(
        campusId: 1,
        ownerId: 20,
        title: 'Casio fx-991EX Scientific Calculator',
        description: 'Available for borrowing between classes.',
        category: RequestCategory.academicEquipment,
        offerType: OfferType.lend,
        condition: ItemCondition.likeNew,
        location: 'Mechanical Block',
        keywords: ['casio', 'scientific', 'calculator'],
        availableFrom: now.subtract(const Duration(hours: 1)),
        status: OfferStatus.available,
        isSeeded: false,
        createdAt: now,
        updatedAt: now,
      );

      final result = MatchingEngine.scoreRequestAgainstOffer(calcRequest, offer);
      expect(result, isNotNull);
      expect(result!.score, greaterThanOrEqualTo(85.0));
      expect(result.reasons, contains('Exact item match'));
      expect(result.reasons, contains('Available for borrowing'));
      expect(result.reasons, contains('Near Mechanical Block'));
    });

    test('rejects incompatible sell offer for pure borrow request', () {
      final sellOffer = MarketplaceOffer(
        campusId: 1,
        ownerId: 20,
        title: 'Casio Scientific Calculator',
        description: 'Selling my calculator',
        category: RequestCategory.academicEquipment,
        offerType: OfferType.sell,
        price: 800,
        condition: ItemCondition.good,
        location: 'Mechanical Block',
        keywords: ['scientific', 'calculator'],
        availableFrom: now.subtract(const Duration(hours: 1)),
        status: OfferStatus.available,
        isSeeded: false,
        createdAt: now,
        updatedAt: now,
      );

      final result =
          MatchingEngine.scoreRequestAgainstOffer(calcRequest, sellOffer);
      expect(result, isNull);
    });
  });
}
