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
import 'enums/lost_found_status.dart' as _ie8ltt6m;
import 'enums/lost_found_type.dart' as _ixbgduwy;

/// A Lost & Found post within a campus.
abstract class LostFoundPost
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  LostFoundPost._({
    this.id,
    required this.campusId,
    required this.creatorId,
    required this.type,
    required this.title,
    required this.description,
    required this.location,
    required this.occurredAt,
    required this.keywords,
    this.imageUrl,
    required this.status,
    bool? isSeeded,
    required this.createdAt,
    required this.updatedAt,
  }) : isSeeded = isSeeded ?? false;

  factory LostFoundPost({
    int? id,
    required int campusId,
    required int creatorId,
    required _ixbgduwy.LostFoundType type,
    required String title,
    required String description,
    required String location,
    required DateTime occurredAt,
    required List<String> keywords,
    String? imageUrl,
    required _ie8ltt6m.LostFoundStatus status,
    bool? isSeeded,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _LostFoundPostImpl;

  factory LostFoundPost.fromJson(Map<String, dynamic> jsonSerialization) {
    return LostFoundPost(
      id: jsonSerialization['id'] as int?,
      campusId: jsonSerialization['campusId'] as int,
      creatorId: jsonSerialization['creatorId'] as int,
      type: _ixbgduwy.LostFoundType.fromJson(
        (jsonSerialization['type'] as String),
      ),
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
      location: jsonSerialization['location'] as String,
      occurredAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['occurredAt'],
      ),
      keywords: _iffq5tiv.Protocol().deserialize<List<String>>(
        jsonSerialization['keywords'],
      ),
      imageUrl: jsonSerialization['imageUrl'] as String?,
      status: _ie8ltt6m.LostFoundStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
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

  static final t = LostFoundPostTable();

  static const db = LostFoundPostRepository._();

  @override
  int? id;

  int campusId;

  int creatorId;

  _ixbgduwy.LostFoundType type;

  String title;

  String description;

  String location;

  DateTime occurredAt;

  List<String> keywords;

  String? imageUrl;

  _ie8ltt6m.LostFoundStatus status;

  bool isSeeded;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [LostFoundPost]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  LostFoundPost copyWith({
    int? id,
    int? campusId,
    int? creatorId,
    _ixbgduwy.LostFoundType? type,
    String? title,
    String? description,
    String? location,
    DateTime? occurredAt,
    List<String>? keywords,
    String? imageUrl,
    _ie8ltt6m.LostFoundStatus? status,
    bool? isSeeded,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'LostFoundPost',
      if (id != null) 'id': id,
      'campusId': campusId,
      'creatorId': creatorId,
      'type': type.toJson(),
      'title': title,
      'description': description,
      'location': location,
      'occurredAt': occurredAt.toJson(),
      'keywords': keywords.toJson(),
      if (imageUrl != null) 'imageUrl': imageUrl,
      'status': status.toJson(),
      'isSeeded': isSeeded,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'LostFoundPost',
      if (id != null) 'id': id,
      'campusId': campusId,
      'creatorId': creatorId,
      'type': type.toJson(),
      'title': title,
      'description': description,
      'location': location,
      'occurredAt': occurredAt.toJson(),
      'keywords': keywords.toJson(),
      if (imageUrl != null) 'imageUrl': imageUrl,
      'status': status.toJson(),
      'isSeeded': isSeeded,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static LostFoundPostInclude include() {
    return LostFoundPostInclude._();
  }

  static LostFoundPostIncludeList includeList({
    _is.WhereExpressionBuilder<LostFoundPostTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<LostFoundPostTable>? orderBy,
    _is.OrderByListBuilder<LostFoundPostTable>? orderByList,
    LostFoundPostInclude? include,
  }) {
    return LostFoundPostIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(LostFoundPost.t),
      orderByList: orderByList?.call(LostFoundPost.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _LostFoundPostImpl extends LostFoundPost {
  _LostFoundPostImpl({
    int? id,
    required int campusId,
    required int creatorId,
    required _ixbgduwy.LostFoundType type,
    required String title,
    required String description,
    required String location,
    required DateTime occurredAt,
    required List<String> keywords,
    String? imageUrl,
    required _ie8ltt6m.LostFoundStatus status,
    bool? isSeeded,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         campusId: campusId,
         creatorId: creatorId,
         type: type,
         title: title,
         description: description,
         location: location,
         occurredAt: occurredAt,
         keywords: keywords,
         imageUrl: imageUrl,
         status: status,
         isSeeded: isSeeded,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [LostFoundPost]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  LostFoundPost copyWith({
    Object? id = _Undefined,
    int? campusId,
    int? creatorId,
    _ixbgduwy.LostFoundType? type,
    String? title,
    String? description,
    String? location,
    DateTime? occurredAt,
    List<String>? keywords,
    Object? imageUrl = _Undefined,
    _ie8ltt6m.LostFoundStatus? status,
    bool? isSeeded,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return LostFoundPost(
      id: id is int? ? id : this.id,
      campusId: campusId ?? this.campusId,
      creatorId: creatorId ?? this.creatorId,
      type: type ?? this.type,
      title: title ?? this.title,
      description: description ?? this.description,
      location: location ?? this.location,
      occurredAt: occurredAt ?? this.occurredAt,
      keywords: keywords ?? this.keywords.map((e0) => e0).toList(),
      imageUrl: imageUrl is String? ? imageUrl : this.imageUrl,
      status: status ?? this.status,
      isSeeded: isSeeded ?? this.isSeeded,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class LostFoundPostUpdateTable extends _is.UpdateTable<LostFoundPostTable> {
  LostFoundPostUpdateTable(super.table);

  _is.ColumnValue<int, int> campusId(int value) => _is.ColumnValue(
    table.campusId,
    value,
  );

  _is.ColumnValue<int, int> creatorId(int value) => _is.ColumnValue(
    table.creatorId,
    value,
  );

  _is.ColumnValue<_ixbgduwy.LostFoundType, _ixbgduwy.LostFoundType> type(
    _ixbgduwy.LostFoundType value,
  ) => _is.ColumnValue(
    table.type,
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

  _is.ColumnValue<String, String> location(String value) => _is.ColumnValue(
    table.location,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> occurredAt(DateTime value) =>
      _is.ColumnValue(
        table.occurredAt,
        value,
      );

  _is.ColumnValue<List<String>, List<String>> keywords(List<String> value) =>
      _is.ColumnValue(
        table.keywords,
        value,
      );

  _is.ColumnValue<String, String> imageUrl(String? value) => _is.ColumnValue(
    table.imageUrl,
    value,
  );

  _is.ColumnValue<_ie8ltt6m.LostFoundStatus, _ie8ltt6m.LostFoundStatus> status(
    _ie8ltt6m.LostFoundStatus value,
  ) => _is.ColumnValue(
    table.status,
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

class LostFoundPostTable extends _is.Table<int?> {
  LostFoundPostTable({super.tableRelation})
    : super(tableName: 'lost_found_post') {
    updateTable = LostFoundPostUpdateTable(this);
    campusId = _is.ColumnInt(
      'campusId',
      this,
    );
    creatorId = _is.ColumnInt(
      'creatorId',
      this,
    );
    type = _is.ColumnEnum(
      'type',
      this,
      _is.EnumSerialization.byName,
    );
    title = _is.ColumnString(
      'title',
      this,
    );
    description = _is.ColumnString(
      'description',
      this,
    );
    location = _is.ColumnString(
      'location',
      this,
    );
    occurredAt = _is.ColumnDateTime(
      'occurredAt',
      this,
    );
    keywords = _is.ColumnSerializable<List<String>>(
      'keywords',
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

  late final LostFoundPostUpdateTable updateTable;

  late final _is.ColumnInt campusId;

  late final _is.ColumnInt creatorId;

  late final _is.ColumnEnum<_ixbgduwy.LostFoundType> type;

  late final _is.ColumnString title;

  late final _is.ColumnString description;

  late final _is.ColumnString location;

  late final _is.ColumnDateTime occurredAt;

  late final _is.ColumnSerializable<List<String>> keywords;

  late final _is.ColumnString imageUrl;

  late final _is.ColumnEnum<_ie8ltt6m.LostFoundStatus> status;

  late final _is.ColumnBool isSeeded;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    campusId,
    creatorId,
    type,
    title,
    description,
    location,
    occurredAt,
    keywords,
    imageUrl,
    status,
    isSeeded,
    createdAt,
    updatedAt,
  ];
}

class LostFoundPostInclude extends _is.IncludeObject {
  LostFoundPostInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => LostFoundPost.t;
}

class LostFoundPostIncludeList extends _is.IncludeList {
  LostFoundPostIncludeList._({
    _is.WhereExpressionBuilder<LostFoundPostTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(LostFoundPost.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => LostFoundPost.t;
}

class LostFoundPostRepository {
  const LostFoundPostRepository._();

  /// Returns a list of [LostFoundPost]s matching the given query parameters.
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
  Future<List<LostFoundPost>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<LostFoundPostTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<LostFoundPostTable>? orderBy,
    _is.OrderByListBuilder<LostFoundPostTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<LostFoundPost>(
      where: where?.call(LostFoundPost.t),
      orderBy: orderBy?.call(LostFoundPost.t),
      orderByList: orderByList?.call(LostFoundPost.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [LostFoundPost]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `LostFoundPost.t`.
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
  _ida.Stream<List<LostFoundPost>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<LostFoundPostTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<LostFoundPostTable>? orderBy,
    _is.OrderByListBuilder<LostFoundPostTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<LostFoundPost>(
      where: where?.call(LostFoundPost.t),
      orderBy: orderBy?.call(LostFoundPost.t),
      orderByList: orderByList?.call(LostFoundPost.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [LostFoundPost] matching the given query parameters.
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
  Future<LostFoundPost?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<LostFoundPostTable>? where,
    int? offset,
    _is.OrderByBuilder<LostFoundPostTable>? orderBy,
    _is.OrderByListBuilder<LostFoundPostTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<LostFoundPost>(
      where: where?.call(LostFoundPost.t),
      orderBy: orderBy?.call(LostFoundPost.t),
      orderByList: orderByList?.call(LostFoundPost.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [LostFoundPost] by its [id] or null if no such row exists.
  Future<LostFoundPost?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<LostFoundPost>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [LostFoundPost]s in the list and returns the inserted rows.
  ///
  /// The returned [LostFoundPost]s will have their `id` fields set.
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
  Future<List<LostFoundPost>> insert(
    _is.DatabaseSession session,
    List<LostFoundPost> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<LostFoundPost>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [LostFoundPost] and returns the inserted row.
  ///
  /// The returned [LostFoundPost] will have its `id` field set.
  Future<LostFoundPost> insertRow(
    _is.DatabaseSession session,
    LostFoundPost row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<LostFoundPost>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [LostFoundPost]s in the list and returns the resulting rows.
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
  /// The returned [LostFoundPost]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<LostFoundPost>> upsert(
    _is.DatabaseSession session,
    List<LostFoundPost> rows, {
    required _is.ColumnSelections<LostFoundPostTable> conflictColumns,
    _is.ColumnSelections<LostFoundPostTable>? updateColumns,
    _is.WhereExpressionBuilder<LostFoundPostTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<LostFoundPost>(
      rows,
      conflictColumns: conflictColumns(LostFoundPost.t),
      updateColumns: updateColumns?.call(LostFoundPost.t),
      updateWhere: updateWhere?.call(LostFoundPost.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [LostFoundPost] and returns the resulting row.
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
  /// The returned [LostFoundPost] will have its `id` field set.
  Future<LostFoundPost?> upsertRow(
    _is.DatabaseSession session,
    LostFoundPost row, {
    required _is.ColumnSelections<LostFoundPostTable> conflictColumns,
    _is.ColumnSelections<LostFoundPostTable>? updateColumns,
    _is.WhereExpressionBuilder<LostFoundPostTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<LostFoundPost>(
      row,
      conflictColumns: conflictColumns(LostFoundPost.t),
      updateColumns: updateColumns?.call(LostFoundPost.t),
      updateWhere: updateWhere?.call(LostFoundPost.t),
      transaction: transaction,
    );
  }

  /// Updates all [LostFoundPost]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<LostFoundPost>> update(
    _is.DatabaseSession session,
    List<LostFoundPost> rows, {
    _is.ColumnSelections<LostFoundPostTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<LostFoundPost>(
      rows,
      columns: columns?.call(LostFoundPost.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [LostFoundPost]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<LostFoundPost> updateRow(
    _is.DatabaseSession session,
    LostFoundPost row, {
    _is.ColumnSelections<LostFoundPostTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<LostFoundPost>(
      row,
      columns: columns?.call(LostFoundPost.t),
      transaction: transaction,
    );
  }

  /// Updates a single [LostFoundPost] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<LostFoundPost?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<LostFoundPostUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<LostFoundPost>(
      id,
      columnValues: columnValues(LostFoundPost.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [LostFoundPost]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<LostFoundPost>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<LostFoundPostUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<LostFoundPostTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<LostFoundPostTable>? orderBy,
    _is.OrderByListBuilder<LostFoundPostTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<LostFoundPost>(
      columnValues: columnValues(LostFoundPost.t.updateTable),
      where: where(LostFoundPost.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(LostFoundPost.t),
      orderByList: orderByList?.call(LostFoundPost.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [LostFoundPost]s in the list and returns the deleted rows.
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
  Future<List<LostFoundPost>> delete(
    _is.DatabaseSession session,
    List<LostFoundPost> rows, {
    _is.OrderByBuilder<LostFoundPostTable>? orderBy,
    _is.OrderByListBuilder<LostFoundPostTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<LostFoundPost>(
      rows,
      orderBy: orderBy?.call(LostFoundPost.t),
      orderByList: orderByList?.call(LostFoundPost.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [LostFoundPost].
  Future<LostFoundPost> deleteRow(
    _is.DatabaseSession session,
    LostFoundPost row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<LostFoundPost>(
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
  Future<List<LostFoundPost>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<LostFoundPostTable> where,
    _is.OrderByBuilder<LostFoundPostTable>? orderBy,
    _is.OrderByListBuilder<LostFoundPostTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<LostFoundPost>(
      where: where(LostFoundPost.t),
      orderBy: orderBy?.call(LostFoundPost.t),
      orderByList: orderByList?.call(LostFoundPost.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<LostFoundPostTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<LostFoundPost>(
      where: where?.call(LostFoundPost.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [LostFoundPost] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<LostFoundPostTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<LostFoundPost>(
      where: where(LostFoundPost.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
