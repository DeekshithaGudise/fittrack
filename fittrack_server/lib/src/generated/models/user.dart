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
import 'package:serverpod/serverpod.dart' as _i1;

abstract class User implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  User._({
    this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.passwordHash,
    required this.emailVerified,
    required this.phoneVerified,
    this.emailOtpHash,
    this.phoneOtpHash,
    this.otpExpiry,
    this.pendingEmail,
    this.pendingPhone,
  });

  factory User({
    int? id,
    required String name,
    required String email,
    required String phone,
    required String passwordHash,
    required bool emailVerified,
    required bool phoneVerified,
    String? emailOtpHash,
    String? phoneOtpHash,
    DateTime? otpExpiry,
    String? pendingEmail,
    String? pendingPhone,
  }) = _UserImpl;

  factory User.fromJson(Map<String, dynamic> jsonSerialization) {
    return User(
      id: jsonSerialization['id'] as int?,
      name: jsonSerialization['name'] as String,
      email: jsonSerialization['email'] as String,
      phone: jsonSerialization['phone'] as String,
      passwordHash: jsonSerialization['passwordHash'] as String,
      emailVerified: _i1.BoolJsonExtension.fromJson(
        jsonSerialization['emailVerified'],
      ),
      phoneVerified: _i1.BoolJsonExtension.fromJson(
        jsonSerialization['phoneVerified'],
      ),
      emailOtpHash: jsonSerialization['emailOtpHash'] as String?,
      phoneOtpHash: jsonSerialization['phoneOtpHash'] as String?,
      otpExpiry: jsonSerialization['otpExpiry'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['otpExpiry']),
      pendingEmail: jsonSerialization['pendingEmail'] as String?,
      pendingPhone: jsonSerialization['pendingPhone'] as String?,
    );
  }

  static final t = UserTable();

  static const db = UserRepository._();

  @override
  int? id;

  String name;

  String email;

  String phone;

  String passwordHash;

  bool emailVerified;

  bool phoneVerified;

  String? emailOtpHash;

  String? phoneOtpHash;

  DateTime? otpExpiry;

  String? pendingEmail;

  String? pendingPhone;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [User]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  User copyWith({
    int? id,
    String? name,
    String? email,
    String? phone,
    String? passwordHash,
    bool? emailVerified,
    bool? phoneVerified,
    String? emailOtpHash,
    String? phoneOtpHash,
    DateTime? otpExpiry,
    String? pendingEmail,
    String? pendingPhone,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'User',
      if (id != null) 'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'passwordHash': passwordHash,
      'emailVerified': emailVerified,
      'phoneVerified': phoneVerified,
      if (emailOtpHash != null) 'emailOtpHash': emailOtpHash,
      if (phoneOtpHash != null) 'phoneOtpHash': phoneOtpHash,
      if (otpExpiry != null) 'otpExpiry': otpExpiry?.toJson(),
      if (pendingEmail != null) 'pendingEmail': pendingEmail,
      if (pendingPhone != null) 'pendingPhone': pendingPhone,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'User',
      if (id != null) 'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'passwordHash': passwordHash,
      'emailVerified': emailVerified,
      'phoneVerified': phoneVerified,
      if (emailOtpHash != null) 'emailOtpHash': emailOtpHash,
      if (phoneOtpHash != null) 'phoneOtpHash': phoneOtpHash,
      if (otpExpiry != null) 'otpExpiry': otpExpiry?.toJson(),
      if (pendingEmail != null) 'pendingEmail': pendingEmail,
      if (pendingPhone != null) 'pendingPhone': pendingPhone,
    };
  }

  static UserInclude include() {
    return UserInclude._();
  }

  static UserIncludeList includeList({
    _i1.WhereExpressionBuilder<UserTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<UserTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<UserTable>? orderByList,
    UserInclude? include,
  }) {
    return UserIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(User.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(User.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UserImpl extends User {
  _UserImpl({
    int? id,
    required String name,
    required String email,
    required String phone,
    required String passwordHash,
    required bool emailVerified,
    required bool phoneVerified,
    String? emailOtpHash,
    String? phoneOtpHash,
    DateTime? otpExpiry,
    String? pendingEmail,
    String? pendingPhone,
  }) : super._(
         id: id,
         name: name,
         email: email,
         phone: phone,
         passwordHash: passwordHash,
         emailVerified: emailVerified,
         phoneVerified: phoneVerified,
         emailOtpHash: emailOtpHash,
         phoneOtpHash: phoneOtpHash,
         otpExpiry: otpExpiry,
         pendingEmail: pendingEmail,
         pendingPhone: pendingPhone,
       );

  /// Returns a shallow copy of this [User]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  User copyWith({
    Object? id = _Undefined,
    String? name,
    String? email,
    String? phone,
    String? passwordHash,
    bool? emailVerified,
    bool? phoneVerified,
    Object? emailOtpHash = _Undefined,
    Object? phoneOtpHash = _Undefined,
    Object? otpExpiry = _Undefined,
    Object? pendingEmail = _Undefined,
    Object? pendingPhone = _Undefined,
  }) {
    return User(
      id: id is int? ? id : this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      passwordHash: passwordHash ?? this.passwordHash,
      emailVerified: emailVerified ?? this.emailVerified,
      phoneVerified: phoneVerified ?? this.phoneVerified,
      emailOtpHash: emailOtpHash is String? ? emailOtpHash : this.emailOtpHash,
      phoneOtpHash: phoneOtpHash is String? ? phoneOtpHash : this.phoneOtpHash,
      otpExpiry: otpExpiry is DateTime? ? otpExpiry : this.otpExpiry,
      pendingEmail: pendingEmail is String? ? pendingEmail : this.pendingEmail,
      pendingPhone: pendingPhone is String? ? pendingPhone : this.pendingPhone,
    );
  }
}

class UserUpdateTable extends _i1.UpdateTable<UserTable> {
  UserUpdateTable(super.table);

  _i1.ColumnValue<String, String> name(String value) => _i1.ColumnValue(
    table.name,
    value,
  );

  _i1.ColumnValue<String, String> email(String value) => _i1.ColumnValue(
    table.email,
    value,
  );

  _i1.ColumnValue<String, String> phone(String value) => _i1.ColumnValue(
    table.phone,
    value,
  );

  _i1.ColumnValue<String, String> passwordHash(String value) => _i1.ColumnValue(
    table.passwordHash,
    value,
  );

  _i1.ColumnValue<bool, bool> emailVerified(bool value) => _i1.ColumnValue(
    table.emailVerified,
    value,
  );

  _i1.ColumnValue<bool, bool> phoneVerified(bool value) => _i1.ColumnValue(
    table.phoneVerified,
    value,
  );

  _i1.ColumnValue<String, String> emailOtpHash(String? value) =>
      _i1.ColumnValue(
        table.emailOtpHash,
        value,
      );

  _i1.ColumnValue<String, String> phoneOtpHash(String? value) =>
      _i1.ColumnValue(
        table.phoneOtpHash,
        value,
      );

  _i1.ColumnValue<DateTime, DateTime> otpExpiry(DateTime? value) =>
      _i1.ColumnValue(
        table.otpExpiry,
        value,
      );

  _i1.ColumnValue<String, String> pendingEmail(String? value) =>
      _i1.ColumnValue(
        table.pendingEmail,
        value,
      );

  _i1.ColumnValue<String, String> pendingPhone(String? value) =>
      _i1.ColumnValue(
        table.pendingPhone,
        value,
      );
}

class UserTable extends _i1.Table<int?> {
  UserTable({super.tableRelation}) : super(tableName: 'user') {
    updateTable = UserUpdateTable(this);
    name = _i1.ColumnString(
      'name',
      this,
    );
    email = _i1.ColumnString(
      'email',
      this,
    );
    phone = _i1.ColumnString(
      'phone',
      this,
    );
    passwordHash = _i1.ColumnString(
      'passwordHash',
      this,
    );
    emailVerified = _i1.ColumnBool(
      'emailVerified',
      this,
    );
    phoneVerified = _i1.ColumnBool(
      'phoneVerified',
      this,
    );
    emailOtpHash = _i1.ColumnString(
      'emailOtpHash',
      this,
    );
    phoneOtpHash = _i1.ColumnString(
      'phoneOtpHash',
      this,
    );
    otpExpiry = _i1.ColumnDateTime(
      'otpExpiry',
      this,
    );
    pendingEmail = _i1.ColumnString(
      'pendingEmail',
      this,
    );
    pendingPhone = _i1.ColumnString(
      'pendingPhone',
      this,
    );
  }

  late final UserUpdateTable updateTable;

  late final _i1.ColumnString name;

  late final _i1.ColumnString email;

  late final _i1.ColumnString phone;

  late final _i1.ColumnString passwordHash;

  late final _i1.ColumnBool emailVerified;

  late final _i1.ColumnBool phoneVerified;

  late final _i1.ColumnString emailOtpHash;

  late final _i1.ColumnString phoneOtpHash;

  late final _i1.ColumnDateTime otpExpiry;

  late final _i1.ColumnString pendingEmail;

  late final _i1.ColumnString pendingPhone;

  @override
  List<_i1.Column> get columns => [
    id,
    name,
    email,
    phone,
    passwordHash,
    emailVerified,
    phoneVerified,
    emailOtpHash,
    phoneOtpHash,
    otpExpiry,
    pendingEmail,
    pendingPhone,
  ];
}

class UserInclude extends _i1.IncludeObject {
  UserInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => User.t;
}

class UserIncludeList extends _i1.IncludeList {
  UserIncludeList._({
    _i1.WhereExpressionBuilder<UserTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(User.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => User.t;
}

class UserRepository {
  const UserRepository._();

  /// Returns a list of [User]s matching the given query parameters.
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
  Future<List<User>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<UserTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<UserTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<UserTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<User>(
      where: where?.call(User.t),
      orderBy: orderBy?.call(User.t),
      orderByList: orderByList?.call(User.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [User] matching the given query parameters.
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
  Future<User?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<UserTable>? where,
    int? offset,
    _i1.OrderByBuilder<UserTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<UserTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<User>(
      where: where?.call(User.t),
      orderBy: orderBy?.call(User.t),
      orderByList: orderByList?.call(User.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [User] by its [id] or null if no such row exists.
  Future<User?> findById(
    _i1.DatabaseSession session,
    int id, {
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<User>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [User]s in the list and returns the inserted rows.
  ///
  /// The returned [User]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<User>> insert(
    _i1.DatabaseSession session,
    List<User> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<User>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [User] and returns the inserted row.
  ///
  /// The returned [User] will have its `id` field set.
  Future<User> insertRow(
    _i1.DatabaseSession session,
    User row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<User>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [User]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<User>> update(
    _i1.DatabaseSession session,
    List<User> rows, {
    _i1.ColumnSelections<UserTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<User>(
      rows,
      columns: columns?.call(User.t),
      transaction: transaction,
    );
  }

  /// Updates a single [User]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<User> updateRow(
    _i1.DatabaseSession session,
    User row, {
    _i1.ColumnSelections<UserTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<User>(
      row,
      columns: columns?.call(User.t),
      transaction: transaction,
    );
  }

  /// Updates a single [User] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<User?> updateById(
    _i1.DatabaseSession session,
    int id, {
    required _i1.ColumnValueListBuilder<UserUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<User>(
      id,
      columnValues: columnValues(User.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [User]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<User>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<UserUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<UserTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<UserTable>? orderBy,
    _i1.OrderByListBuilder<UserTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<User>(
      columnValues: columnValues(User.t.updateTable),
      where: where(User.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(User.t),
      orderByList: orderByList?.call(User.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [User]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<User>> delete(
    _i1.DatabaseSession session,
    List<User> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<User>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [User].
  Future<User> deleteRow(
    _i1.DatabaseSession session,
    User row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<User>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<User>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<UserTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<User>(
      where: where(User.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<UserTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<User>(
      where: where?.call(User.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [User] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<UserTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<User>(
      where: where(User.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
