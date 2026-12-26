import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/auth_guard.dart';

class CampusEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Lists all available campuses (needed during onboarding before membership).
  Future<List<Campus>> listCampuses(Session session) async {
    return Campus.db.find(
      session,
      orderBy: (t) => t.name,
    );
  }

  /// Joins a campus after verifying the student's academic email domain.
  Future<CampusMembership> joinCampus(
    Session session, {
    required int campusId,
    required String institutionalEmail,
    required String name,
    required String department,
    required int year,
  }) async {
    final userId = AuthGuard.requireAuthenticatedUserId(session);
    final campus = await Campus.db.findById(session, campusId);
    if (campus == null) {
      throw ArgumentError('Selected campus does not exist.');
    }

    final normalizedEmail = institutionalEmail.trim().toLowerCase();
    if (!AuthGuard.isApprovedAcademicEmail(campus, normalizedEmail)) {
      throw StateError(
        'Email domain is not approved for ${campus.name}. '
        'Allowed domains: ${campus.approvedEmailDomains.join(', ')}',
      );
    }

    final cleanName = name.trim();
    final cleanDept = department.trim();
    if (cleanName.isEmpty || cleanDept.isEmpty) {
      throw ArgumentError('Name and department are required.');
    }
    if (year < 1 || year > 8) {
      throw ArgumentError('Year must be between 1 and 8.');
    }

    final domain = normalizedEmail.split('@').last;
    final now = DateTime.now().toUtc();

    var profile = await StudentProfile.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(userId),
    );

    if (profile == null) {
      final demoSeed = await StudentProfile.db.findFirstRow(
        session,
        where: (t) =>
            t.email.equals(normalizedEmail) &
            t.isDemoAccount.equals(true) &
            t.authUserId.like('seed:%'),
      );
      if (demoSeed != null) {
        demoSeed.authUserId = userId;
        demoSeed.updatedAt = now;
        profile = await StudentProfile.db.updateRow(session, demoSeed);
      }
    }

    if (profile == null) {
      profile = await StudentProfile.db.insertRow(
        session,
        StudentProfile(
          authUserId: userId,
          campusId: campusId,
          email: normalizedEmail,
          name: cleanName,
          department: cleanDept,
          year: year,
          completedExchanges: 0,
          isDemoAccount: false,
          createdAt: now,
          updatedAt: now,
        ),
      );
    } else {
      profile.campusId = campusId;
      profile.email = normalizedEmail;
      profile.name = cleanName;
      profile.department = cleanDept;
      profile.year = year;
      profile.updatedAt = now;
      profile = await StudentProfile.db.updateRow(session, profile);
    }

    final existingMembership = await CampusMembership.db.findFirstRow(
      session,
      where: (t) =>
          t.studentId.equals(profile!.id!) & t.campusId.equals(campusId),
    );

    if (existingMembership != null) {
      existingMembership.verificationStatus = VerificationStatus.verified;
      existingMembership.verifiedDomain = domain;
      return CampusMembership.db.updateRow(session, existingMembership);
    }

    return CampusMembership.db.insertRow(
      session,
      CampusMembership(
        studentId: profile.id!,
        campusId: campusId,
        verificationStatus: VerificationStatus.verified,
        verifiedDomain: domain,
        joinedAt: now,
      ),
    );
  }

  /// Returns the verified student's current campus and profile, or null if not onboarded.
  Future<StudentProfile?> getMyOnboardingStatus(Session session) async {
    final userId = AuthGuard.requireAuthenticatedUserId(session);
    return StudentProfile.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(userId),
    );
  }
}
