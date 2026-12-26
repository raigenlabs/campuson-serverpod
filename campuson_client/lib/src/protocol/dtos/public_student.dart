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

/// Publicly safe student profile view (excludes private email/authUserId).
abstract class PublicStudent
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PublicStudent._({
    required this.id,
    this.campusId,
    required this.name,
    required this.department,
    required this.year,
    this.bio,
    this.avatarUrl,
    required this.completedExchanges,
    required this.isVerified,
    required this.isDemoAccount,
  });

  factory PublicStudent({
    required int id,
    int? campusId,
    required String name,
    required String department,
    required int year,
    String? bio,
    String? avatarUrl,
    required int completedExchanges,
    required bool isVerified,
    required bool isDemoAccount,
  }) = _PublicStudentImpl;

  factory PublicStudent.fromJson(Map<String, dynamic> jsonSerialization) {
    return PublicStudent(
      id: jsonSerialization['id'] as int,
      campusId: jsonSerialization['campusId'] as int?,
      name: jsonSerialization['name'] as String,
      department: jsonSerialization['department'] as String,
      year: jsonSerialization['year'] as int,
      bio: jsonSerialization['bio'] as String?,
      avatarUrl: jsonSerialization['avatarUrl'] as String?,
      completedExchanges: jsonSerialization['completedExchanges'] as int,
      isVerified: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isVerified'],
      ),
      isDemoAccount: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isDemoAccount'],
      ),
    );
  }

  int id;

  int? campusId;

  String name;

  String department;

  int year;

  String? bio;

  String? avatarUrl;

  int completedExchanges;

  bool isVerified;

  bool isDemoAccount;

  /// Returns a shallow copy of this [PublicStudent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PublicStudent copyWith({
    int? id,
    int? campusId,
    String? name,
    String? department,
    int? year,
    String? bio,
    String? avatarUrl,
    int? completedExchanges,
    bool? isVerified,
    bool? isDemoAccount,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PublicStudent',
      'id': id,
      if (campusId != null) 'campusId': campusId,
      'name': name,
      'department': department,
      'year': year,
      if (bio != null) 'bio': bio,
      if (avatarUrl != null) 'avatarUrl': avatarUrl,
      'completedExchanges': completedExchanges,
      'isVerified': isVerified,
      'isDemoAccount': isDemoAccount,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PublicStudent',
      'id': id,
      if (campusId != null) 'campusId': campusId,
      'name': name,
      'department': department,
      'year': year,
      if (bio != null) 'bio': bio,
      if (avatarUrl != null) 'avatarUrl': avatarUrl,
      'completedExchanges': completedExchanges,
      'isVerified': isVerified,
      'isDemoAccount': isDemoAccount,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PublicStudentImpl extends PublicStudent {
  _PublicStudentImpl({
    required int id,
    int? campusId,
    required String name,
    required String department,
    required int year,
    String? bio,
    String? avatarUrl,
    required int completedExchanges,
    required bool isVerified,
    required bool isDemoAccount,
  }) : super._(
         id: id,
         campusId: campusId,
         name: name,
         department: department,
         year: year,
         bio: bio,
         avatarUrl: avatarUrl,
         completedExchanges: completedExchanges,
         isVerified: isVerified,
         isDemoAccount: isDemoAccount,
       );

  /// Returns a shallow copy of this [PublicStudent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PublicStudent copyWith({
    int? id,
    Object? campusId = _Undefined,
    String? name,
    String? department,
    int? year,
    Object? bio = _Undefined,
    Object? avatarUrl = _Undefined,
    int? completedExchanges,
    bool? isVerified,
    bool? isDemoAccount,
  }) {
    return PublicStudent(
      id: id ?? this.id,
      campusId: campusId is int? ? campusId : this.campusId,
      name: name ?? this.name,
      department: department ?? this.department,
      year: year ?? this.year,
      bio: bio is String? ? bio : this.bio,
      avatarUrl: avatarUrl is String? ? avatarUrl : this.avatarUrl,
      completedExchanges: completedExchanges ?? this.completedExchanges,
      isVerified: isVerified ?? this.isVerified,
      isDemoAccount: isDemoAccount ?? this.isDemoAccount,
    );
  }
}
