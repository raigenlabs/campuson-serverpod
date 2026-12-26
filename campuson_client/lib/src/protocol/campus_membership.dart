/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'enums/verification_status.dart' as _i7319zdt;

/// Tracks verified membership of a student in a specific campus.
abstract class CampusMembership
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CampusMembership._({
    this.id,
    required this.studentId,
    required this.campusId,
    required this.verificationStatus,
    required this.verifiedDomain,
    required this.joinedAt,
  });

  factory CampusMembership({
    int? id,
    required int studentId,
    required int campusId,
    required _i7319zdt.VerificationStatus verificationStatus,
    required String verifiedDomain,
    required DateTime joinedAt,
  }) = _CampusMembershipImpl;

  factory CampusMembership.fromJson(Map<String, dynamic> jsonSerialization) {
    return CampusMembership(
      id: jsonSerialization['id'] as int?,
      studentId: jsonSerialization['studentId'] as int,
      campusId: jsonSerialization['campusId'] as int,
      verificationStatus: _i7319zdt.VerificationStatus.fromJson(
        (jsonSerialization['verificationStatus'] as String),
      ),
      verifiedDomain: jsonSerialization['verifiedDomain'] as String,
      joinedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['joinedAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int studentId;

  int campusId;

  _i7319zdt.VerificationStatus verificationStatus;

  String verifiedDomain;

  DateTime joinedAt;

  /// Returns a shallow copy of this [CampusMembership]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CampusMembership copyWith({
    int? id,
    int? studentId,
    int? campusId,
    _i7319zdt.VerificationStatus? verificationStatus,
    String? verifiedDomain,
    DateTime? joinedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CampusMembership',
      if (id != null) 'id': id,
      'studentId': studentId,
      'campusId': campusId,
      'verificationStatus': verificationStatus.toJson(),
      'verifiedDomain': verifiedDomain,
      'joinedAt': joinedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CampusMembership',
      if (id != null) 'id': id,
      'studentId': studentId,
      'campusId': campusId,
      'verificationStatus': verificationStatus.toJson(),
      'verifiedDomain': verifiedDomain,
      'joinedAt': joinedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CampusMembershipImpl extends CampusMembership {
  _CampusMembershipImpl({
    int? id,
    required int studentId,
    required int campusId,
    required _i7319zdt.VerificationStatus verificationStatus,
    required String verifiedDomain,
    required DateTime joinedAt,
  }) : super._(
         id: id,
         studentId: studentId,
         campusId: campusId,
         verificationStatus: verificationStatus,
         verifiedDomain: verifiedDomain,
         joinedAt: joinedAt,
       );

  /// Returns a shallow copy of this [CampusMembership]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CampusMembership copyWith({
    Object? id = _Undefined,
    int? studentId,
    int? campusId,
    _i7319zdt.VerificationStatus? verificationStatus,
    String? verifiedDomain,
    DateTime? joinedAt,
  }) {
    return CampusMembership(
      id: id is int? ? id : this.id,
      studentId: studentId ?? this.studentId,
      campusId: campusId ?? this.campusId,
      verificationStatus: verificationStatus ?? this.verificationStatus,
      verifiedDomain: verifiedDomain ?? this.verifiedDomain,
      joinedAt: joinedAt ?? this.joinedAt,
    );
  }
}
