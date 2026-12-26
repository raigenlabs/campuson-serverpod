import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Holds the verified acting student and their campus context.
class VerifiedStudentContext {
  VerifiedStudentContext({
    required this.profile,
    required this.campus,
    required this.membership,
  });

  final StudentProfile profile;
  final Campus campus;
  final CampusMembership membership;
}

/// Centralized authentication and campus-isolation authorization helpers.
class AuthGuard {
  AuthGuard._();

  /// Returns the authenticated Serverpod user identifier or throws.
  static String requireAuthenticatedUserId(Session session) {
    final auth = session.authenticated;
    if (auth == null || auth.userIdentifier.isEmpty) {
      throw StateError('Authentication required.');
    }
    return auth.userIdentifier;
  }

  /// Ensures the caller has a StudentProfile and verified CampusMembership.
  static Future<VerifiedStudentContext> requireVerifiedStudent(
    Session session,
  ) async {
    final userId = requireAuthenticatedUserId(session);
    final profile = await StudentProfile.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(userId),
    );
    if (profile == null || profile.campusId == null) {
      throw StateError('Campus onboarding required before accessing campus data.');
    }

    final campusId = profile.campusId!;
    final membership = await CampusMembership.db.findFirstRow(
      session,
      where: (t) =>
          t.studentId.equals(profile.id!) &
          t.campusId.equals(campusId) &
          t.verificationStatus.equals(VerificationStatus.verified),
    );
    if (membership == null) {
      throw StateError('Verified campus membership required.');
    }

    final campus = await Campus.db.findById(session, campusId);
    if (campus == null) {
      throw StateError('Campus not found.');
    }

    return VerifiedStudentContext(
      profile: profile,
      campus: campus,
      membership: membership,
    );
  }

  /// Validates that [email] belongs to one of [campus.approvedEmailDomains].
  static bool isApprovedAcademicEmail(Campus campus, String email) {
    final normalized = email.trim().toLowerCase();
    final atIndex = normalized.lastIndexOf('@');
    if (atIndex <= 0 || atIndex == normalized.length - 1) {
      return false;
    }
    final domain = normalized.substring(atIndex + 1);
    for (final approved in campus.approvedEmailDomains) {
      final target = approved.trim().toLowerCase();
      if (domain == target || domain.endsWith('.$target')) {
        return true;
      }
    }
    return false;
  }

  /// Strips private fields (email, authUserId) before returning student data.
  static PublicStudent toPublicStudent(
    StudentProfile profile, {
    bool isVerified = true,
  }) {
    return PublicStudent(
      id: profile.id!,
      campusId: profile.campusId,
      name: profile.name,
      department: profile.department,
      year: profile.year,
      bio: profile.bio,
      avatarUrl: profile.avatarUrl,
      completedExchanges: profile.completedExchanges,
      isVerified: isVerified,
      isDemoAccount: profile.isDemoAccount,
    );
  }
}
