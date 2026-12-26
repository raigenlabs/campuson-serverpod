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
import 'package:serverpod/serverpod.dart' as _is;
import 'enums/notification_type.dart' as _ij5x7qg1;

/// Persistent in-app notification for a student.
abstract class CampusNotification
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  CampusNotification._({
    this.id,
    required this.recipientId,
    required this.campusId,
    required this.type,
    required this.title,
    required this.body,
    required this.relatedEntityType,
    required this.relatedEntityId,
    bool? isRead,
    required this.createdAt,
  }) : isRead = isRead ?? false;

  factory CampusNotification({
    int? id,
    required int recipientId,
    required int campusId,
    required _ij5x7qg1.NotificationType type,
    required String title,
    required String body,
    required String relatedEntityType,
    required int relatedEntityId,
    bool? isRead,
    required DateTime createdAt,
  }) = _CampusNotificationImpl;

  factory CampusNotification.fromJson(Map<String, dynamic> jsonSerialization) {
    return CampusNotification(
      id: jsonSerialization['id'] as int?,
      recipientId: jsonSerialization['recipientId'] as int,
      campusId: jsonSerialization['campusId'] as int,
      type: _ij5x7qg1.NotificationType.fromJson(
        (jsonSerialization['type'] as String),
      ),
      title: jsonSerialization['title'] as String,
      body: jsonSerialization['body'] as String,
      relatedEntityType: jsonSerialization['relatedEntityType'] as String,
      relatedEntityId: jsonSerialization['relatedEntityId'] as int,
      isRead: jsonSerialization['isRead'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isRead']),
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = CampusNotificationTable();

  static const db = CampusNotificationRepository._();

  @override
  int? id;

  int recipientId;

  int campusId;

  _ij5x7qg1.NotificationType type;

  String title;

  String body;

  String relatedEntityType;

  int relatedEntityId;

  bool isRead;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [CampusNotification]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CampusNotification copyWith({
    int? id,
    int? recipientId,
    int? campusId,
    _ij5x7qg1.NotificationType? type,
    String? title,
    String? body,
    String? relatedEntityType,
    int? relatedEntityId,
    bool? isRead,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CampusNotification',
      if (id != null) 'id': id,
      'recipientId': recipientId,
      'campusId': campusId,
      'type': type.toJson(),
      'title': title,
      'body': body,
      'relatedEntityType': relatedEntityType,
      'relatedEntityId': relatedEntityId,
      'isRead': isRead,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CampusNotification',
      if (id != null) 'id': id,
      'recipientId': recipientId,
      'campusId': campusId,
      'type': type.toJson(),
      'title': title,
      'body': body,
      'relatedEntityType': relatedEntityType,
      'relatedEntityId': relatedEntityId,
      'isRead': isRead,
      'createdAt': createdAt.toJson(),
    };
  }

  static CampusNotificationInclude include() {
    return CampusNotificationInclude._();
  }

  static CampusNotificationIncludeList includeList({
    _is.WhereExpressionBuilder<CampusNotificationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CampusNotificationTable>? orderBy,
    _is.OrderByListBuilder<CampusNotificationTable>? orderByList,
    CampusNotificationInclude? include,
  }) {
    return CampusNotificationIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CampusNotification.t),
      orderByList: orderByList?.call(CampusNotification.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CampusNotificationImpl extends CampusNotification {
  _CampusNotificationImpl({
    int? id,
    required int recipientId,
    required int campusId,
    required _ij5x7qg1.NotificationType type,
    required String title,
    required String body,
    required String relatedEntityType,
    required int relatedEntityId,
    bool? isRead,
    required DateTime createdAt,
  }) : super._(
         id: id,
         recipientId: recipientId,
         campusId: campusId,
         type: type,
         title: title,
         body: body,
         relatedEntityType: relatedEntityType,
         relatedEntityId: relatedEntityId,
         isRead: isRead,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [CampusNotification]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CampusNotification copyWith({
    Object? id = _Undefined,
    int? recipientId,
    int? campusId,
    _ij5x7qg1.NotificationType? type,
    String? title,
    String? body,
    String? relatedEntityType,
    int? relatedEntityId,
    bool? isRead,
    DateTime? createdAt,
  }) {
    return CampusNotification(
      id: id is int? ? id : this.id,
      recipientId: recipientId ?? this.recipientId,
      campusId: campusId ?? this.campusId,
      type: type ?? this.type,
      title: title ?? this.title,
      body: body ?? this.body,
      relatedEntityType: relatedEntityType ?? this.relatedEntityType,
      relatedEntityId: relatedEntityId ?? this.relatedEntityId,
      isRead: isRead ?? this.isRead,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class CampusNotificationUpdateTable
    extends _is.UpdateTable<CampusNotificationTable> {
  CampusNotificationUpdateTable(super.table);

  _is.ColumnValue<int, int> recipientId(int value) => _is.ColumnValue(
    table.recipientId,
    value,
  );

  _is.ColumnValue<int, int> campusId(int value) => _is.ColumnValue(
    table.campusId,
    value,
  );

  _is.ColumnValue<_ij5x7qg1.NotificationType, _ij5x7qg1.NotificationType> type(
    _ij5x7qg1.NotificationType value,
  ) => _is.ColumnValue(
    table.type,
    value,
  );

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<String, String> body(String value) => _is.ColumnValue(
    table.body,
    value,
  );

  _is.ColumnValue<String, String> relatedEntityType(String value) =>
      _is.ColumnValue(
        table.relatedEntityType,
        value,
      );

  _is.ColumnValue<int, int> relatedEntityId(int value) => _is.ColumnValue(
    table.relatedEntityId,
    value,
  );

  _is.ColumnValue<bool, bool> isRead(bool value) => _is.ColumnValue(
    table.isRead,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class CampusNotificationTable extends _is.Table<int?> {
  CampusNotificationTable({super.tableRelation})
    : super(tableName: 'campus_notification') {
    updateTable = CampusNotificationUpdateTable(this);
    recipientId = _is.ColumnInt(
      'recipientId',
      this,
    );
    campusId = _is.ColumnInt(
      'campusId',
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
    body = _is.ColumnString(
      'body',
      this,
    );
    relatedEntityType = _is.ColumnString(
      'relatedEntityType',
      this,
    );
    relatedEntityId = _is.ColumnInt(
      'relatedEntityId',
      this,
    );
    isRead = _is.ColumnBool(
      'isRead',
      this,
      hasDefault: true,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final CampusNotificationUpdateTable updateTable;

  late final _is.ColumnInt recipientId;

  late final _is.ColumnInt campusId;

  late final _is.ColumnEnum<_ij5x7qg1.NotificationType> type;

  late final _is.ColumnString title;

  late final _is.ColumnString body;

  late final _is.ColumnString relatedEntityType;

  late final _is.ColumnInt relatedEntityId;

  late final _is.ColumnBool isRead;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    recipientId,
    campusId,
    type,
    title,
    body,
    relatedEntityType,
    relatedEntityId,
    isRead,
    createdAt,
  ];
}

class CampusNotificationInclude extends _is.IncludeObject {
  CampusNotificationInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => CampusNotification.t;
}

class CampusNotificationIncludeList extends _is.IncludeList {
  CampusNotificationIncludeList._({
    _is.WhereExpressionBuilder<CampusNotificationTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(CampusNotification.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => CampusNotification.t;
}

class CampusNotificationRepository {
  const CampusNotificationRepository._();

  /// Returns a list of [CampusNotification]s matching the given query parameters.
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
  Future<List<CampusNotification>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CampusNotificationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CampusNotificationTable>? orderBy,
    _is.OrderByListBuilder<CampusNotificationTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<CampusNotification>(
      where: where?.call(CampusNotification.t),
      orderBy: orderBy?.call(CampusNotification.t),
      orderByList: orderByList?.call(CampusNotification.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [CampusNotification]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `CampusNotification.t`.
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
  _ida.Stream<List<CampusNotification>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CampusNotificationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CampusNotificationTable>? orderBy,
    _is.OrderByListBuilder<CampusNotificationTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<CampusNotification>(
      where: where?.call(CampusNotification.t),
      orderBy: orderBy?.call(CampusNotification.t),
      orderByList: orderByList?.call(CampusNotification.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [CampusNotification] matching the given query parameters.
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
  Future<CampusNotification?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CampusNotificationTable>? where,
    int? offset,
    _is.OrderByBuilder<CampusNotificationTable>? orderBy,
    _is.OrderByListBuilder<CampusNotificationTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<CampusNotification>(
      where: where?.call(CampusNotification.t),
      orderBy: orderBy?.call(CampusNotification.t),
      orderByList: orderByList?.call(CampusNotification.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [CampusNotification] by its [id] or null if no such row exists.
  Future<CampusNotification?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<CampusNotification>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [CampusNotification]s in the list and returns the inserted rows.
  ///
  /// The returned [CampusNotification]s will have their `id` fields set.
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
  Future<List<CampusNotification>> insert(
    _is.DatabaseSession session,
    List<CampusNotification> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<CampusNotification>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [CampusNotification] and returns the inserted row.
  ///
  /// The returned [CampusNotification] will have its `id` field set.
  Future<CampusNotification> insertRow(
    _is.DatabaseSession session,
    CampusNotification row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<CampusNotification>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [CampusNotification]s in the list and returns the resulting rows.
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
  /// The returned [CampusNotification]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CampusNotification>> upsert(
    _is.DatabaseSession session,
    List<CampusNotification> rows, {
    required _is.ColumnSelections<CampusNotificationTable> conflictColumns,
    _is.ColumnSelections<CampusNotificationTable>? updateColumns,
    _is.WhereExpressionBuilder<CampusNotificationTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<CampusNotification>(
      rows,
      conflictColumns: conflictColumns(CampusNotification.t),
      updateColumns: updateColumns?.call(CampusNotification.t),
      updateWhere: updateWhere?.call(CampusNotification.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [CampusNotification] and returns the resulting row.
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
  /// The returned [CampusNotification] will have its `id` field set.
  Future<CampusNotification?> upsertRow(
    _is.DatabaseSession session,
    CampusNotification row, {
    required _is.ColumnSelections<CampusNotificationTable> conflictColumns,
    _is.ColumnSelections<CampusNotificationTable>? updateColumns,
    _is.WhereExpressionBuilder<CampusNotificationTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<CampusNotification>(
      row,
      conflictColumns: conflictColumns(CampusNotification.t),
      updateColumns: updateColumns?.call(CampusNotification.t),
      updateWhere: updateWhere?.call(CampusNotification.t),
      transaction: transaction,
    );
  }

  /// Updates all [CampusNotification]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CampusNotification>> update(
    _is.DatabaseSession session,
    List<CampusNotification> rows, {
    _is.ColumnSelections<CampusNotificationTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<CampusNotification>(
      rows,
      columns: columns?.call(CampusNotification.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [CampusNotification]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<CampusNotification> updateRow(
    _is.DatabaseSession session,
    CampusNotification row, {
    _is.ColumnSelections<CampusNotificationTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<CampusNotification>(
      row,
      columns: columns?.call(CampusNotification.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CampusNotification] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<CampusNotification?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<CampusNotificationUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<CampusNotification>(
      id,
      columnValues: columnValues(CampusNotification.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [CampusNotification]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CampusNotification>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<CampusNotificationUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<CampusNotificationTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CampusNotificationTable>? orderBy,
    _is.OrderByListBuilder<CampusNotificationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<CampusNotification>(
      columnValues: columnValues(CampusNotification.t.updateTable),
      where: where(CampusNotification.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CampusNotification.t),
      orderByList: orderByList?.call(CampusNotification.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [CampusNotification]s in the list and returns the deleted rows.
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
  Future<List<CampusNotification>> delete(
    _is.DatabaseSession session,
    List<CampusNotification> rows, {
    _is.OrderByBuilder<CampusNotificationTable>? orderBy,
    _is.OrderByListBuilder<CampusNotificationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<CampusNotification>(
      rows,
      orderBy: orderBy?.call(CampusNotification.t),
      orderByList: orderByList?.call(CampusNotification.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [CampusNotification].
  Future<CampusNotification> deleteRow(
    _is.DatabaseSession session,
    CampusNotification row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<CampusNotification>(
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
  Future<List<CampusNotification>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CampusNotificationTable> where,
    _is.OrderByBuilder<CampusNotificationTable>? orderBy,
    _is.OrderByListBuilder<CampusNotificationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<CampusNotification>(
      where: where(CampusNotification.t),
      orderBy: orderBy?.call(CampusNotification.t),
      orderByList: orderByList?.call(CampusNotification.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CampusNotificationTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<CampusNotification>(
      where: where?.call(CampusNotification.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [CampusNotification] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CampusNotificationTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<CampusNotification>(
      where: where(CampusNotification.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
