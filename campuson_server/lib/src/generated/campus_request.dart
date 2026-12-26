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
import 'dart:async' as _ida;
import 'package:campuson_server/src/generated/protocol.dart' as _iffq5tiv;
import 'package:serverpod/serverpod.dart' as _is;
import 'enums/request_category.dart' as _irttj75b;
import 'enums/request_intent.dart' as _ib4cdeyc;
import 'enums/request_status.dart' as _i4nvmvf1;
import 'enums/urgency_level.dart' as _ic819mp4;

/// A time-sensitive Flash Request posted by a verified student.
abstract class CampusRequest
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  CampusRequest._({
    this.id,
    required this.campusId,
    required this.creatorId,
    required this.title,
    required this.description,
    required this.category,
    required this.intent,
    required this.itemKeywords,
    required this.location,
    required this.urgency,
    required this.requiredBy,
    this.returnBy,
    required this.expiresAt,
    this.imageUrl,
    required this.status,
    this.acceptedMatchId,
    bool? isSeeded,
    required this.createdAt,
    required this.updatedAt,
  }) : isSeeded = isSeeded ?? false;

  factory CampusRequest({
    int? id,
    required int campusId,
    required int creatorId,
    required String title,
    required String description,
    required _irttj75b.RequestCategory category,
    required _ib4cdeyc.RequestIntent intent,
    required List<String> itemKeywords,
    required String location,
    required _ic819mp4.UrgencyLevel urgency,
    required DateTime requiredBy,
    DateTime? returnBy,
    required DateTime expiresAt,
    String? imageUrl,
    required _i4nvmvf1.RequestStatus status,
    int? acceptedMatchId,
    bool? isSeeded,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _CampusRequestImpl;

  factory CampusRequest.fromJson(Map<String, dynamic> jsonSerialization) {
    return CampusRequest(
      id: jsonSerialization['id'] as int?,
      campusId: jsonSerialization['campusId'] as int,
      creatorId: jsonSerialization['creatorId'] as int,
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
      category: _irttj75b.RequestCategory.fromJson(
        (jsonSerialization['category'] as String),
      ),
      intent: _ib4cdeyc.RequestIntent.fromJson(
        (jsonSerialization['intent'] as String),
      ),
      itemKeywords: _iffq5tiv.Protocol().deserialize<List<String>>(
        jsonSerialization['itemKeywords'],
      ),
      location: jsonSerialization['location'] as String,
      urgency: _ic819mp4.UrgencyLevel.fromJson(
        (jsonSerialization['urgency'] as String),
      ),
      requiredBy: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['requiredBy'],
      ),
      returnBy: jsonSerialization['returnBy'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['returnBy']),
      expiresAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['expiresAt'],
      ),
      imageUrl: jsonSerialization['imageUrl'] as String?,
      status: _i4nvmvf1.RequestStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      acceptedMatchId: jsonSerialization['acceptedMatchId'] as int?,
      isSeeded: jsonSerialization['isSeeded'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isSeeded']),
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = CampusRequestTable();

  static const db = CampusRequestRepository._();

  @override
  int? id;

  int campusId;

  int creatorId;

  String title;

  String description;

  _irttj75b.RequestCategory category;

  _ib4cdeyc.RequestIntent intent;

  List<String> itemKeywords;

  String location;

  _ic819mp4.UrgencyLevel urgency;

  DateTime requiredBy;

  DateTime? returnBy;

  DateTime expiresAt;

  String? imageUrl;

  _i4nvmvf1.RequestStatus status;

  int? acceptedMatchId;

  bool isSeeded;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [CampusRequest]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CampusRequest copyWith({
    int? id,
    int? campusId,
    int? creatorId,
    String? title,
    String? description,
    _irttj75b.RequestCategory? category,
    _ib4cdeyc.RequestIntent? intent,
    List<String>? itemKeywords,
    String? location,
    _ic819mp4.UrgencyLevel? urgency,
    DateTime? requiredBy,
    DateTime? returnBy = const _is.$UndefinedDateTime(),
    DateTime? expiresAt,
    String? imageUrl,
    _i4nvmvf1.RequestStatus? status,
    int? acceptedMatchId,
    bool? isSeeded,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CampusRequest',
      if (id != null) 'id': id,
      'campusId': campusId,
      'creatorId': creatorId,
      'title': title,
      'description': description,
      'category': category.toJson(),
      'intent': intent.toJson(),
      'itemKeywords': itemKeywords.toJson(),
      'location': location,
      'urgency': urgency.toJson(),
      'requiredBy': requiredBy.toJson(),
      if (returnBy != null) 'returnBy': returnBy?.toJson(),
      'expiresAt': expiresAt.toJson(),
      if (imageUrl != null) 'imageUrl': imageUrl,
      'status': status.toJson(),
      if (acceptedMatchId != null) 'acceptedMatchId': acceptedMatchId,
      'isSeeded': isSeeded,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CampusRequest',
      if (id != null) 'id': id,
      'campusId': campusId,
      'creatorId': creatorId,
      'title': title,
      'description': description,
      'category': category.toJson(),
      'intent': intent.toJson(),
      'itemKeywords': itemKeywords.toJson(),
      'location': location,
      'urgency': urgency.toJson(),
      'requiredBy': requiredBy.toJson(),
      if (returnBy != null) 'returnBy': returnBy?.toJson(),
      'expiresAt': expiresAt.toJson(),
      if (imageUrl != null) 'imageUrl': imageUrl,
      'status': status.toJson(),
      if (acceptedMatchId != null) 'acceptedMatchId': acceptedMatchId,
      'isSeeded': isSeeded,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static CampusRequestInclude include() {
    return CampusRequestInclude._();
  }

  static CampusRequestIncludeList includeList({
    _is.WhereExpressionBuilder<CampusRequestTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CampusRequestTable>? orderBy,
    _is.OrderByListBuilder<CampusRequestTable>? orderByList,
    CampusRequestInclude? include,
  }) {
    return CampusRequestIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CampusRequest.t),
      orderByList: orderByList?.call(CampusRequest.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CampusRequestImpl extends CampusRequest {
  _CampusRequestImpl({
    int? id,
    required int campusId,
    required int creatorId,
    required String title,
    required String description,
    required _irttj75b.RequestCategory category,
    required _ib4cdeyc.RequestIntent intent,
    required List<String> itemKeywords,
    required String location,
    required _ic819mp4.UrgencyLevel urgency,
    required DateTime requiredBy,
    DateTime? returnBy,
    required DateTime expiresAt,
    String? imageUrl,
    required _i4nvmvf1.RequestStatus status,
    int? acceptedMatchId,
    bool? isSeeded,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         campusId: campusId,
         creatorId: creatorId,
         title: title,
         description: description,
         category: category,
         intent: intent,
         itemKeywords: itemKeywords,
         location: location,
         urgency: urgency,
         requiredBy: requiredBy,
         returnBy: returnBy,
         expiresAt: expiresAt,
         imageUrl: imageUrl,
         status: status,
         acceptedMatchId: acceptedMatchId,
         isSeeded: isSeeded,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [CampusRequest]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CampusRequest copyWith({
    Object? id = _Undefined,
    int? campusId,
    int? creatorId,
    String? title,
    String? description,
    _irttj75b.RequestCategory? category,
    _ib4cdeyc.RequestIntent? intent,
    List<String>? itemKeywords,
    String? location,
    _ic819mp4.UrgencyLevel? urgency,
    DateTime? requiredBy,
    DateTime? returnBy = const _is.$UndefinedDateTime(),
    DateTime? expiresAt,
    Object? imageUrl = _Undefined,
    _i4nvmvf1.RequestStatus? status,
    Object? acceptedMatchId = _Undefined,
    bool? isSeeded,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return CampusRequest(
      id: id is int? ? id : this.id,
      campusId: campusId ?? this.campusId,
      creatorId: creatorId ?? this.creatorId,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      intent: intent ?? this.intent,
      itemKeywords: itemKeywords ?? this.itemKeywords.map((e0) => e0).toList(),
      location: location ?? this.location,
      urgency: urgency ?? this.urgency,
      requiredBy: requiredBy ?? this.requiredBy,
      returnBy: returnBy is _is.UndefinedSentinel ? this.returnBy : returnBy,
      expiresAt: expiresAt ?? this.expiresAt,
      imageUrl: imageUrl is String? ? imageUrl : this.imageUrl,
      status: status ?? this.status,
      acceptedMatchId: acceptedMatchId is int?
          ? acceptedMatchId
          : this.acceptedMatchId,
      isSeeded: isSeeded ?? this.isSeeded,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class CampusRequestUpdateTable extends _is.UpdateTable<CampusRequestTable> {
  CampusRequestUpdateTable(super.table);

  _is.ColumnValue<int, int> campusId(int value) => _is.ColumnValue(
    table.campusId,
    value,
  );

  _is.ColumnValue<int, int> creatorId(int value) => _is.ColumnValue(
    table.creatorId,
    value,
  );

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<String, String> description(String value) => _is.ColumnValue(
    table.description,
    value,
  );

  _is.ColumnValue<_irttj75b.RequestCategory, _irttj75b.RequestCategory>
  category(_irttj75b.RequestCategory value) => _is.ColumnValue(
    table.category,
    value,
  );

  _is.ColumnValue<_ib4cdeyc.RequestIntent, _ib4cdeyc.RequestIntent> intent(
    _ib4cdeyc.RequestIntent value,
  ) => _is.ColumnValue(
    table.intent,
    value,
  );

  _is.ColumnValue<List<String>, List<String>> itemKeywords(
    List<String> value,
  ) => _is.ColumnValue(
    table.itemKeywords,
    value,
  );

  _is.ColumnValue<String, String> location(String value) => _is.ColumnValue(
    table.location,
    value,
  );

  _is.ColumnValue<_ic819mp4.UrgencyLevel, _ic819mp4.UrgencyLevel> urgency(
    _ic819mp4.UrgencyLevel value,
  ) => _is.ColumnValue(
    table.urgency,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> requiredBy(DateTime value) =>
      _is.ColumnValue(
        table.requiredBy,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> returnBy(DateTime? value) =>
      _is.ColumnValue(
        table.returnBy,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> expiresAt(DateTime value) =>
      _is.ColumnValue(
        table.expiresAt,
        value,
      );

  _is.ColumnValue<String, String> imageUrl(String? value) => _is.ColumnValue(
    table.imageUrl,
    value,
  );

  _is.ColumnValue<_i4nvmvf1.RequestStatus, _i4nvmvf1.RequestStatus> status(
    _i4nvmvf1.RequestStatus value,
  ) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<int, int> acceptedMatchId(int? value) => _is.ColumnValue(
    table.acceptedMatchId,
    value,
  );

  _is.ColumnValue<bool, bool> isSeeded(bool value) => _is.ColumnValue(
    table.isSeeded,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );
}

class CampusRequestTable extends _is.Table<int?> {
  CampusRequestTable({super.tableRelation})
    : super(tableName: 'campus_request') {
    updateTable = CampusRequestUpdateTable(this);
    campusId = _is.ColumnInt(
      'campusId',
      this,
    );
    creatorId = _is.ColumnInt(
      'creatorId',
      this,
    );
    title = _is.ColumnString(
      'title',
      this,
    );
    description = _is.ColumnString(
      'description',
      this,
    );
    category = _is.ColumnEnum(
      'category',
      this,
      _is.EnumSerialization.byName,
    );
    intent = _is.ColumnEnum(
      'intent',
      this,
      _is.EnumSerialization.byName,
    );
    itemKeywords = _is.ColumnSerializable<List<String>>(
      'itemKeywords',
      this,
    );
    location = _is.ColumnString(
      'location',
      this,
    );
    urgency = _is.ColumnEnum(
      'urgency',
      this,
      _is.EnumSerialization.byName,
    );
    requiredBy = _is.ColumnDateTime(
      'requiredBy',
      this,
    );
    returnBy = _is.ColumnDateTime(
      'returnBy',
      this,
    );
    expiresAt = _is.ColumnDateTime(
      'expiresAt',
      this,
    );
    imageUrl = _is.ColumnString(
      'imageUrl',
      this,
    );
    status = _is.ColumnEnum(
      'status',
      this,
      _is.EnumSerialization.byName,
    );
    acceptedMatchId = _is.ColumnInt(
      'acceptedMatchId',
      this,
    );
    isSeeded = _is.ColumnBool(
      'isSeeded',
      this,
      hasDefault: true,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
    );
  }

  late final CampusRequestUpdateTable updateTable;

  late final _is.ColumnInt campusId;

  late final _is.ColumnInt creatorId;

  late final _is.ColumnString title;

  late final _is.ColumnString description;

  late final _is.ColumnEnum<_irttj75b.RequestCategory> category;

  late final _is.ColumnEnum<_ib4cdeyc.RequestIntent> intent;

  late final _is.ColumnSerializable<List<String>> itemKeywords;

  late final _is.ColumnString location;

  late final _is.ColumnEnum<_ic819mp4.UrgencyLevel> urgency;

  late final _is.ColumnDateTime requiredBy;

  late final _is.ColumnDateTime returnBy;

  late final _is.ColumnDateTime expiresAt;

  late final _is.ColumnString imageUrl;

  late final _is.ColumnEnum<_i4nvmvf1.RequestStatus> status;

  late final _is.ColumnInt acceptedMatchId;

  late final _is.ColumnBool isSeeded;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    campusId,
    creatorId,
    title,
    description,
    category,
    intent,
    itemKeywords,
    location,
    urgency,
    requiredBy,
    returnBy,
    expiresAt,
    imageUrl,
    status,
    acceptedMatchId,
    isSeeded,
    createdAt,
    updatedAt,
  ];
}

class CampusRequestInclude extends _is.IncludeObject {
  CampusRequestInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => CampusRequest.t;
}

class CampusRequestIncludeList extends _is.IncludeList {
  CampusRequestIncludeList._({
    _is.WhereExpressionBuilder<CampusRequestTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(CampusRequest.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => CampusRequest.t;
}

class CampusRequestRepository {
  const CampusRequestRepository._();

  /// Returns a list of [CampusRequest]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<CampusRequest>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CampusRequestTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CampusRequestTable>? orderBy,
    _is.OrderByListBuilder<CampusRequestTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<CampusRequest>(
      where: where?.call(CampusRequest.t),
      orderBy: orderBy?.call(CampusRequest.t),
      orderByList: orderByList?.call(CampusRequest.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [CampusRequest]s matching the given query parameters every time the
  /// source tables are modified.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `CampusRequest.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<CampusRequest>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CampusRequestTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CampusRequestTable>? orderBy,
    _is.OrderByListBuilder<CampusRequestTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<CampusRequest>(
      where: where?.call(CampusRequest.t),
      orderBy: orderBy?.call(CampusRequest.t),
      orderByList: orderByList?.call(CampusRequest.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [CampusRequest] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<CampusRequest?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CampusRequestTable>? where,
    int? offset,
    _is.OrderByBuilder<CampusRequestTable>? orderBy,
    _is.OrderByListBuilder<CampusRequestTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<CampusRequest>(
      where: where?.call(CampusRequest.t),
      orderBy: orderBy?.call(CampusRequest.t),
      orderByList: orderByList?.call(CampusRequest.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [CampusRequest] by its [id] or null if no such row exists.
  Future<CampusRequest?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<CampusRequest>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [CampusRequest]s in the list and returns the inserted rows.
  ///
  /// The returned [CampusRequest]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CampusRequest>> insert(
    _is.DatabaseSession session,
    List<CampusRequest> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<CampusRequest>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [CampusRequest] and returns the inserted row.
  ///
  /// The returned [CampusRequest] will have its `id` field set.
  Future<CampusRequest> insertRow(
    _is.DatabaseSession session,
    CampusRequest row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<CampusRequest>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [CampusRequest]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [CampusRequest]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CampusRequest>> upsert(
    _is.DatabaseSession session,
    List<CampusRequest> rows, {
    required _is.ColumnSelections<CampusRequestTable> conflictColumns,
    _is.ColumnSelections<CampusRequestTable>? updateColumns,
    _is.WhereExpressionBuilder<CampusRequestTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<CampusRequest>(
      rows,
      conflictColumns: conflictColumns(CampusRequest.t),
      updateColumns: updateColumns?.call(CampusRequest.t),
      updateWhere: updateWhere?.call(CampusRequest.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [CampusRequest] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [CampusRequest] will have its `id` field set.
  Future<CampusRequest?> upsertRow(
    _is.DatabaseSession session,
    CampusRequest row, {
    required _is.ColumnSelections<CampusRequestTable> conflictColumns,
    _is.ColumnSelections<CampusRequestTable>? updateColumns,
    _is.WhereExpressionBuilder<CampusRequestTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<CampusRequest>(
      row,
      conflictColumns: conflictColumns(CampusRequest.t),
      updateColumns: updateColumns?.call(CampusRequest.t),
      updateWhere: updateWhere?.call(CampusRequest.t),
      transaction: transaction,
    );
  }

  /// Updates all [CampusRequest]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CampusRequest>> update(
    _is.DatabaseSession session,
    List<CampusRequest> rows, {
    _is.ColumnSelections<CampusRequestTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<CampusRequest>(
      rows,
      columns: columns?.call(CampusRequest.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [CampusRequest]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<CampusRequest> updateRow(
    _is.DatabaseSession session,
    CampusRequest row, {
    _is.ColumnSelections<CampusRequestTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<CampusRequest>(
      row,
      columns: columns?.call(CampusRequest.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CampusRequest] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<CampusRequest?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<CampusRequestUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<CampusRequest>(
      id,
      columnValues: columnValues(CampusRequest.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [CampusRequest]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CampusRequest>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<CampusRequestUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<CampusRequestTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CampusRequestTable>? orderBy,
    _is.OrderByListBuilder<CampusRequestTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<CampusRequest>(
      columnValues: columnValues(CampusRequest.t.updateTable),
      where: where(CampusRequest.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CampusRequest.t),
      orderByList: orderByList?.call(CampusRequest.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [CampusRequest]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CampusRequest>> delete(
    _is.DatabaseSession session,
    List<CampusRequest> rows, {
    _is.OrderByBuilder<CampusRequestTable>? orderBy,
    _is.OrderByListBuilder<CampusRequestTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<CampusRequest>(
      rows,
      orderBy: orderBy?.call(CampusRequest.t),
      orderByList: orderByList?.call(CampusRequest.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [CampusRequest].
  Future<CampusRequest> deleteRow(
    _is.DatabaseSession session,
    CampusRequest row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<CampusRequest>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CampusRequest>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CampusRequestTable> where,
    _is.OrderByBuilder<CampusRequestTable>? orderBy,
    _is.OrderByListBuilder<CampusRequestTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<CampusRequest>(
      where: where(CampusRequest.t),
      orderBy: orderBy?.call(CampusRequest.t),
      orderByList: orderByList?.call(CampusRequest.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CampusRequestTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<CampusRequest>(
      where: where?.call(CampusRequest.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [CampusRequest] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CampusRequestTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<CampusRequest>(
      where: where(CampusRequest.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
