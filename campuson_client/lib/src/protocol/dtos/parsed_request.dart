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
import 'package:campuson_client/src/protocol/protocol.dart' as _i0pp0d7u;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import '../enums/request_category.dart' as _ii5juumb;
import '../enums/request_intent.dart' as _i2zqurag;
import '../enums/urgency_level.dart' as _i0bbzcxy;

/// Structured result from AI or deterministic natural-language request parsing.
abstract class ParsedRequest
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ParsedRequest._({
    required this.title,
    required this.description,
    required this.category,
    required this.intent,
    required this.itemKeywords,
    this.location,
    required this.urgency,
    this.requiredInMinutes,
    this.returnInMinutes,
    required this.usedAi,
    required this.confidenceNote,
  });

  factory ParsedRequest({
    required String title,
    required String description,
    required _ii5juumb.RequestCategory category,
    required _i2zqurag.RequestIntent intent,
    required List<String> itemKeywords,
    String? location,
    required _i0bbzcxy.UrgencyLevel urgency,
    int? requiredInMinutes,
    int? returnInMinutes,
    required bool usedAi,
    required String confidenceNote,
  }) = _ParsedRequestImpl;

  factory ParsedRequest.fromJson(Map<String, dynamic> jsonSerialization) {
    return ParsedRequest(
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
      category: _ii5juumb.RequestCategory.fromJson(
        (jsonSerialization['category'] as String),
      ),
      intent: _i2zqurag.RequestIntent.fromJson(
        (jsonSerialization['intent'] as String),
      ),
      itemKeywords: _i0pp0d7u.Protocol().deserialize<List<String>>(
        jsonSerialization['itemKeywords'],
      ),
      location: jsonSerialization['location'] as String?,
      urgency: _i0bbzcxy.UrgencyLevel.fromJson(
        (jsonSerialization['urgency'] as String),
      ),
      requiredInMinutes: jsonSerialization['requiredInMinutes'] as int?,
      returnInMinutes: jsonSerialization['returnInMinutes'] as int?,
      usedAi: _isc.BoolJsonExtension.fromJson(jsonSerialization['usedAi']),
      confidenceNote: jsonSerialization['confidenceNote'] as String,
    );
  }

  String title;

  String description;

  _ii5juumb.RequestCategory category;

  _i2zqurag.RequestIntent intent;

  List<String> itemKeywords;

  String? location;

  _i0bbzcxy.UrgencyLevel urgency;

  int? requiredInMinutes;

  int? returnInMinutes;

  bool usedAi;

  String confidenceNote;

  /// Returns a shallow copy of this [ParsedRequest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ParsedRequest copyWith({
    String? title,
    String? description,
    _ii5juumb.RequestCategory? category,
    _i2zqurag.RequestIntent? intent,
    List<String>? itemKeywords,
    String? location,
    _i0bbzcxy.UrgencyLevel? urgency,
    int? requiredInMinutes,
    int? returnInMinutes,
    bool? usedAi,
    String? confidenceNote,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ParsedRequest',
      'title': title,
      'description': description,
      'category': category.toJson(),
      'intent': intent.toJson(),
      'itemKeywords': itemKeywords.toJson(),
      if (location != null) 'location': location,
      'urgency': urgency.toJson(),
      if (requiredInMinutes != null) 'requiredInMinutes': requiredInMinutes,
      if (returnInMinutes != null) 'returnInMinutes': returnInMinutes,
      'usedAi': usedAi,
      'confidenceNote': confidenceNote,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ParsedRequest',
      'title': title,
      'description': description,
      'category': category.toJson(),
      'intent': intent.toJson(),
      'itemKeywords': itemKeywords.toJson(),
      if (location != null) 'location': location,
      'urgency': urgency.toJson(),
      if (requiredInMinutes != null) 'requiredInMinutes': requiredInMinutes,
      if (returnInMinutes != null) 'returnInMinutes': returnInMinutes,
      'usedAi': usedAi,
      'confidenceNote': confidenceNote,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ParsedRequestImpl extends ParsedRequest {
  _ParsedRequestImpl({
    required String title,
    required String description,
    required _ii5juumb.RequestCategory category,
    required _i2zqurag.RequestIntent intent,
    required List<String> itemKeywords,
    String? location,
    required _i0bbzcxy.UrgencyLevel urgency,
    int? requiredInMinutes,
    int? returnInMinutes,
    required bool usedAi,
    required String confidenceNote,
  }) : super._(
         title: title,
         description: description,
         category: category,
         intent: intent,
         itemKeywords: itemKeywords,
         location: location,
         urgency: urgency,
         requiredInMinutes: requiredInMinutes,
         returnInMinutes: returnInMinutes,
         usedAi: usedAi,
         confidenceNote: confidenceNote,
       );

  /// Returns a shallow copy of this [ParsedRequest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ParsedRequest copyWith({
    String? title,
    String? description,
    _ii5juumb.RequestCategory? category,
    _i2zqurag.RequestIntent? intent,
    List<String>? itemKeywords,
    Object? location = _Undefined,
    _i0bbzcxy.UrgencyLevel? urgency,
    Object? requiredInMinutes = _Undefined,
    Object? returnInMinutes = _Undefined,
    bool? usedAi,
    String? confidenceNote,
  }) {
    return ParsedRequest(
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      intent: intent ?? this.intent,
      itemKeywords: itemKeywords ?? this.itemKeywords.map((e0) => e0).toList(),
      location: location is String? ? location : this.location,
      urgency: urgency ?? this.urgency,
      requiredInMinutes: requiredInMinutes is int?
          ? requiredInMinutes
          : this.requiredInMinutes,
      returnInMinutes: returnInMinutes is int?
          ? returnInMinutes
          : this.returnInMinutes,
      usedAi: usedAi ?? this.usedAi,
      confidenceNote: confidenceNote ?? this.confidenceNote,
    );
  }
}
