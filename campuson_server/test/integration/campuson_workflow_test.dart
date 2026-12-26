import 'package:campuson_server/src/generated/protocol.dart';
import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('CampusOn End-to-End Backend Workflow', (
    sessionBuilder,
    endpoints,
  ) {
    final studentA = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(
        'auth-student-a',
        {},
      ),
    );
    final studentB = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(
        'auth-student-b',
        {},
      ),
    );
    final mitStudent = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(
        'auth-mit-c',
        {},
      ),
    );

    test(
      'enforces campus domain verification, isolation, matching, chat, and fulfillment',
      () async {
        // 1. Seed campuses
        final seeded = await endpoints.seed.seedDemoData(sessionBuilder);
        expect(seeded['campuses'], greaterThanOrEqualTo(2));

        final campuses = await endpoints.campus.listCampuses(studentA);
        final iitd = campuses.firstWhere((c) => c.shortName == 'IIT Delhi');
        final mit = campuses.firstWhere((c) => c.shortName == 'MIT');

        // 2. Reject invalid email domain for IITD
        await expectLater(
          endpoints.campus.joinCampus(
            studentA,
            campusId: iitd.id!,
            institutionalEmail: 'hacker@gmail.com',
            name: 'Test User',
            department: 'CS',
            year: 2,
          ),
          throwsA(isA<StateError>()),
        );

        // 3. Student A & B join IITD; Student C joins MIT
        await endpoints.campus.joinCampus(
          studentA,
          campusId: iitd.id!,
          institutionalEmail: 'aarav@iitd.ac.in',
          name: 'Aarav',
          department: 'Mechanical Engineering',
          year: 3,
        );
        await endpoints.campus.joinCampus(
          studentB,
          campusId: iitd.id!,
          institutionalEmail: 'diya@iitd.ac.in',
          name: 'Diya',
          department: 'Electrical Engineering',
          year: 3,
        );
        await endpoints.campus.joinCampus(
          mitStudent,
          campusId: mit.id!,
          institutionalEmail: 'sam@mit.edu',
          name: 'Sam MIT',
          department: 'EECS',
          year: 2,
        );

        // 4. Student B lists a Scientific Calculator
        final offerRes = await endpoints.marketplace.createOffer(
          studentB,
          title: 'Casio fx-991EX Scientific Calculator',
          description: 'Available to borrow near Mechanical Block',
          category: RequestCategory.academicEquipment,
          offerType: OfferType.lend,
          condition: ItemCondition.likeNew,
          location: 'Mechanical Block',
        );
        expect(offerRes.offer.status, OfferStatus.available);

        // 5. Student A parses natural-language request & publishes
        final parsed = await endpoints.request.parseNaturalLanguage(
          studentA,
          'Need a scientific calculator near Mechanical Block in the next 30 minutes. Can return it by 4 PM.',
        );
        expect(parsed.intent, RequestIntent.borrow);

        final reqRes = await endpoints.request.createRequest(
          studentA,
          title: parsed.title,
          description: parsed.description,
          category: parsed.category,
          intent: parsed.intent,
          itemKeywords: parsed.itemKeywords,
          location: parsed.location ?? 'Mechanical Block',
          urgency: parsed.urgency,
          requiredBy: DateTime.now().toUtc().add(const Duration(minutes: 30)),
        );
        expect(reqRes.matchCount, greaterThanOrEqualTo(1));

        // 6. Cross-campus isolation: MIT student cannot see IITD request
        await expectLater(
          endpoints.request.getRequestDetails(mitStudent, reqRes.request.id!),
          throwsA(isA<StateError>()),
        );
        final mitRequests = await endpoints.request.listRequests(
          mitStudent,
          includeInactive: false,
          onlyMine: false,
          limit: 30,
          offset: 0,
        );
        expect(
          mitRequests.any((r) => r.request.id == reqRes.request.id),
          isFalse,
        );

        // 7. Student B views matches and accepts
        final matches = await endpoints.matching.getMatchesForRequest(
          studentB,
          reqRes.request.id!,
        );
        expect(matches, isNotEmpty);
        final myMatch = matches.firstWhere(
          (m) => m.offer.id == offerRes.offer.id,
        );
        expect(myMatch.match.score, greaterThanOrEqualTo(75.0));

        final accepted = await endpoints.matching.acceptMatch(
          studentB,
          myMatch.match.id!,
        );
        expect(accepted.match.status, MatchStatus.accepted);
        expect(accepted.match.conversationId, isNotNull);

        // 8. Persistent messaging in the opened conversation
        final convId = accepted.match.conversationId!;
        await endpoints.messaging.sendMessage(
          studentB,
          conversationId: convId,
          text: 'I have the calculator at Mechanical Block room 204.',
        );
        await endpoints.messaging.sendMessage(
          studentA,
          conversationId: convId,
          text: 'On my way, thanks!',
        );

        final messages = await endpoints.messaging.getMessages(
          studentA,
          convId,
          limit: 50,
          offset: 0,
        );
        expect(messages.length, 2);

        // MIT student cannot access IITD conversation
        await expectLater(
          endpoints.messaging.getMessages(
            mitStudent,
            convId,
            limit: 50,
            offset: 0,
          ),
          throwsA(isA<StateError>()),
        );

        // 9. Student A marks request fulfilled
        final fulfilled = await endpoints.request.fulfillRequest(
          studentA,
          reqRes.request.id!,
        );
        expect(fulfilled.status, RequestStatus.fulfilled);

        // Lend offer returns to available
        final offerAfter = await endpoints.marketplace.getOfferDetails(
          studentB,
          offerRes.offer.id!,
        );
        expect(offerAfter.offer.status, OfferStatus.available);
      },
    );
  });
}
