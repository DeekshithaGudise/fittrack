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
import 'package:serverpod_client/serverpod_client.dart' as _i1;

abstract class User implements _i1.SerializableModel {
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

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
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
