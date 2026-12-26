import 'package:serverpod/serverpod.dart' hide Message;

import '../generated/protocol.dart';
import 'matching_engine.dart';
import 'messaging_service.dart';

/// Development/demo-only seed service.
/// Clearly marks all seeded records (`isSeeded = true`, `isDemoAccount = true`)
/// so they are separated from organic user activity.
class SeedService {
  SeedService._();

  static Future<Map<String, int>> seedIfEmpty(Session session) async {
    final existingCampuses = await Campus.db.count(session);
    if (existingCampuses > 0) {
      return {'campuses': existingCampuses, 'seeded': 0};
    }

    final now = DateTime.now().toUtc();

    // 1. Create two isolated campuses
    final iitd = await Campus.db.insertRow(
      session,
      Campus(
        name: 'Indian Institute of Technology Delhi',
        shortName: 'IIT Delhi',
        city: 'New Delhi',
        approvedEmailDomains: ['iitd.ac.in', 'alumni.iitd.ac.in'],
        locations: [
          'Mechanical Block',
          'Central Library',
          'Lecture Hall Complex',
          'Bharti Building',
          'Karakoram Hostel',
          'Nilgiri Hostel',
          'Main Canteen',
          'SAC Sports Complex',
        ],
        createdAt: now,
      ),
    );

    final mit = await Campus.db.insertRow(
      session,
      Campus(
        name: 'Massachusetts Institute of Technology',
        shortName: 'MIT',
        city: 'Cambridge',
        approvedEmailDomains: ['mit.edu'],
        locations: [
          'Stata Center',
          'Hayden Library',
          'Building 10',
          'Student Center',
          'Simmons Hall',
        ],
        createdAt: now,
      ),
    );

    // 2. Create 16 realistic IITD students + 2 MIT students (for isolation testing)
    final iitdStudentsData = [
      ('seed:arjun', 'arjun@iitd.ac.in', 'Arjun Mehta', 'Mechanical Engineering', 3, true),
      ('seed:priya', 'priya@iitd.ac.in', 'Priya Sharma', 'Electrical Engineering', 3, true),
      ('seed:rohan', 'rohan@iitd.ac.in', 'Rohan Verma', 'Computer Science', 4, false),
      ('seed:ananya', 'ananya@iitd.ac.in', 'Ananya Iyer', 'Design', 2, false),
      ('seed:kabir', 'kabir@iitd.ac.in', 'Kabir Singh', 'Civil Engineering', 3, false),
      ('seed:neha', 'neha@iitd.ac.in', 'Neha Gupta', 'Physics', 2, false),
      ('seed:vikram', 'vikram@iitd.ac.in', 'Vikram Nair', 'Mechanical Engineering', 4, false),
      ('seed:isha', 'isha@iitd.ac.in', 'Isha Patel', 'Chemical Engineering', 1, false),
      ('seed:aditya', 'aditya@iitd.ac.in', 'Aditya Rao', 'Computer Science', 2, false),
      ('seed:sana', 'sana@iitd.ac.in', 'Sana Khan', 'Biotechnology', 3, false),
      ('seed:dev', 'dev@iitd.ac.in', 'Devansh Joshi', 'Electrical Engineering', 4, false),
      ('seed:meera', 'meera@iitd.ac.in', 'Meera Krishnan', 'Textile Engineering', 2, false),
      ('seed:rahul', 'rahul@iitd.ac.in', 'Rahul Bansal', 'Mathematics', 3, false),
      ('seed:tanya', 'tanya@iitd.ac.in', 'Tanya Kapoor', 'Design', 4, false),
      ('seed:kunal', 'kunal@iitd.ac.in', 'Kunal Malhotra', 'Civil Engineering', 1, false),
      ('seed:riya', 'riya@iitd.ac.in', 'Riya Sen', 'Computer Science', 3, false),
    ];

    final profiles = <StudentProfile>[];
    for (final s in iitdStudentsData) {
      final p = await StudentProfile.db.insertRow(
        session,
        StudentProfile(
          authUserId: s.$1,
          campusId: iitd.id!,
          email: s.$2,
          name: s.$3,
          department: s.$4,
          year: s.$5,
          bio: '${s.$4} • Year ${s.$5} at IIT Delhi',
          completedExchanges: s.$6 ? 4 : 2,
          isDemoAccount: s.$6,
          createdAt: now,
          updatedAt: now,
        ),
      );
      await CampusMembership.db.insertRow(
        session,
        CampusMembership(
          studentId: p.id!,
          campusId: iitd.id!,
          verificationStatus: VerificationStatus.verified,
          verifiedDomain: 'iitd.ac.in',
          joinedAt: now,
        ),
      );
      profiles.add(p);
    }

    // 2 MIT students for cross-campus isolation verification
    for (final s in [
      ('seed:alex_mit', 'alex@mit.edu', 'Alex Rivera', 'EECS', 3),
      ('seed:maya_mit', 'maya@mit.edu', 'Maya Lin', 'MechE', 2),
    ]) {
      final p = await StudentProfile.db.insertRow(
        session,
        StudentProfile(
          authUserId: s.$1,
          campusId: mit.id!,
          email: s.$2,
          name: s.$3,
          department: s.$4,
          year: s.$5,
          bio: '${s.$4} at MIT',
          completedExchanges: 1,
          isDemoAccount: false,
          createdAt: now,
          updatedAt: now,
        ),
      );
      await CampusMembership.db.insertRow(
        session,
        CampusMembership(
          studentId: p.id!,
          campusId: mit.id!,
          verificationStatus: VerificationStatus.verified,
          verifiedDomain: 'mit.edu',
          joinedAt: now,
        ),
      );
    }

    final arjun = profiles[0];
    final priya = profiles[1];
    final rohan = profiles[2];
    final ananya = profiles[3];
    final kabir = profiles[4];
    final vikram = profiles[6];

    // 3. Marketplace Offers (including Scenario 1 Calculator & Scenario 2 Chair)
    final offersData = [
      (
        priya.id!,
        'Casio fx-991EX Scientific Calculator',
        'Available for borrowing between classes. Working perfectly with fresh battery.',
        RequestCategory.academicEquipment,
        OfferType.lend,
        null,
        ItemCondition.likeNew,
        'Mechanical Block',
        ['calculator', 'scientific', 'casio', 'fx-991ex', 'exam'],
      ),
      (
        vikram.id!,
        'Ergonomic Hostel Study Chair',
        'Comfortable mesh-back study chair, selling because I am graduating.',
        RequestCategory.furniture,
        OfferType.sell,
        1200.0,
        ItemCondition.good,
        'Karakoram Hostel',
        ['chair', 'study', 'hostel', 'furniture', 'mesh'],
      ),
      (
        rohan.id!,
        'USB-C 65W Laptop Charger',
        'Spare Type-C PD charger, can lend for a few hours near LHC or Bharti.',
        RequestCategory.electronics,
        OfferType.lend,
        null,
        ItemCondition.good,
        'Lecture Hall Complex',
        ['charger', 'usb-c', 'laptop', 'adapter', 'typec'],
      ),
      (
        ananya.id!,
        'Engineering Drawing Drafter & Kit',
        'Complete mini-drafter with compass box. Free to borrow for labs.',
        RequestCategory.academicEquipment,
        OfferType.lend,
        null,
        ItemCondition.good,
        'Mechanical Block',
        ['drafter', 'drawing', 'compass', 'lab', 'engineering'],
      ),
      (
        kabir.id!,
        'Electric Kettle 1.5L Prestige',
        'Clean stainless steel kettle, works great for hostel rooms.',
        RequestCategory.hostelEssentials,
        OfferType.sell,
        450.0,
        ItemCondition.good,
        'Nilgiri Hostel',
        ['kettle', 'electric', 'hostel', 'boiler'],
      ),
      (
        rohan.id!,
        'CLRS Introduction to Algorithms (4th Ed)',
        'Hardcover copy with minimal highlights, selling at half price.',
        RequestCategory.booksAndNotes,
        OfferType.sell,
        650.0,
        ItemCondition.likeNew,
        'Central Library',
        ['clrs', 'algorithms', 'book', 'textbook', 'cs'],
      ),
      (
        ananya.id!,
        'Yonex Badminton Racket + 2 Shuttles',
        'Spare racket available for evening games at SAC.',
        RequestCategory.sports,
        OfferType.lend,
        null,
        ItemCondition.good,
        'SAC Sports Complex',
        ['badminton', 'racket', 'yonex', 'sports'],
      ),
    ];

    for (final o in offersData) {
      await MarketplaceOffer.db.insertRow(
        session,
        MarketplaceOffer(
          campusId: iitd.id!,
          ownerId: o.$1,
          title: o.$2,
          description: o.$3,
          category: o.$4,
          offerType: o.$5,
          price: o.$6,
          condition: o.$7,
          location: o.$8,
          keywords: o.$9,
          availableFrom: now.subtract(const Duration(hours: 2)),
          availableUntil: now.add(const Duration(days: 14)),
          status: OfferStatus.available,
          isSeeded: true,
          createdAt: now,
          updatedAt: now,
        ),
      );
    }

    // 4. Active Flash Requests (Scenario 2 Hostel Chair + others)
    final chairRequest = await CampusRequest.db.insertRow(
      session,
      CampusRequest(
        campusId: iitd.id!,
        creatorId: arjun.id!,
        title: 'Affordable Hostel Study Chair',
        description:
            'Looking to buy a good second-hand study chair near Karakoram Hostel today.',
        category: RequestCategory.furniture,
        intent: RequestIntent.buy,
        itemKeywords: ['chair', 'study', 'hostel', 'furniture'],
        location: 'Karakoram Hostel',
        urgency: UrgencyLevel.medium,
        requiredBy: now.add(const Duration(hours: 6)),
        expiresAt: now.add(const Duration(hours: 6)),
        status: RequestStatus.active,
        isSeeded: true,
        createdAt: now,
        updatedAt: now,
      ),
    );

    final chargerRequest = await CampusRequest.db.insertRow(
      session,
      CampusRequest(
        campusId: iitd.id!,
        creatorId: kabir.id!,
        title: 'USB-C Laptop Charger',
        description:
            'Need a 65W Type-C charger at Lecture Hall Complex for 1 hour.',
        category: RequestCategory.electronics,
        intent: RequestIntent.borrow,
        itemKeywords: ['charger', 'usb-c', 'laptop', 'typec'],
        location: 'Lecture Hall Complex',
        urgency: UrgencyLevel.high,
        requiredBy: now.add(const Duration(minutes: 45)),
        returnBy: now.add(const Duration(hours: 2)),
        expiresAt: now.add(const Duration(minutes: 45)),
        status: RequestStatus.active,
        isSeeded: true,
        createdAt: now,
        updatedAt: now,
      ),
    );

    await MatchingEngine.evaluateMatchesForRequest(
      session,
      chairRequest,
      notifyUsers: false,
    );
    await MatchingEngine.evaluateMatchesForRequest(
      session,
      chargerRequest,
      notifyUsers: false,
    );

    // 5. Scenario 3 — Lost & Found ID Card near Central Library
    await LostFoundPost.db.insertRow(
      session,
      LostFoundPost(
        campusId: iitd.id!,
        creatorId: arjun.id!,
        type: LostFoundType.lost,
        title: 'IITD Student ID Card',
        description:
            'Lost my blue student ID card with lanyard near Central Library reading room.',
        location: 'Central Library',
        occurredAt: now.subtract(const Duration(hours: 3)),
        keywords: ['id', 'card', 'student', 'lanyard', 'library'],
        status: LostFoundStatus.lost,
        isSeeded: true,
        createdAt: now,
        updatedAt: now,
      ),
    );

    await LostFoundPost.db.insertRow(
      session,
      LostFoundPost(
        campusId: iitd.id!,
        creatorId: rohan.id!,
        type: LostFoundType.found,
        title: 'Found Student ID Card (Blue Lanyard)',
        description:
            'Found a student identity card on the 2nd floor desk at Central Library.',
        location: 'Central Library',
        occurredAt: now.subtract(const Duration(hours: 1)),
        keywords: ['id', 'card', 'student', 'lanyard', 'identity'],
        status: LostFoundStatus.found,
        isSeeded: true,
        createdAt: now,
        updatedAt: now,
      ),
    );

    // 6. Existing sample conversation
    final conv = await MessagingService.getOrCreateConversation(
      session,
      campusId: iitd.id!,
      studentAId: arjun.id!,
      studentBId: vikram.id!,
      contextType: 'offer',
      contextEntityId: 2,
      contextTitle: 'Ergonomic Hostel Study Chair',
    );
    await Message.db.insertRow(
      session,
      Message(
        conversationId: conv.id!,
        senderId: arjun.id!,
        text: 'Hey Vikram! Is the study chair still available at Karakoram?',
        createdAt: now.subtract(const Duration(minutes: 15)),
      ),
    );
    final reply = await Message.db.insertRow(
      session,
      Message(
        conversationId: conv.id!,
        senderId: vikram.id!,
        text: 'Yes! You can check it out after 5 PM today.',
        createdAt: now.subtract(const Duration(minutes: 10)),
      ),
    );
    conv.lastMessageText = reply.text;
    conv.lastMessageAt = reply.createdAt;
    await Conversation.db.updateRow(session, conv);

    return {
      'campuses': 2,
      'students': profiles.length + 2,
      'offers': offersData.length,
    };
  }
}
