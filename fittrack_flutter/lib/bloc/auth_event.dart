import 'package:equatable/equatable.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object?> get props => [];
}

class RegisterSubmitted extends AuthEvent {
  final String name;
  final String email;
  final String phone;
  final String password;

  const RegisterSubmitted({
    required this.name,
    required this.email,
    required this.phone,
    required this.password,
  });

  @override
  List<Object?> get props => [name, email, phone, password];
}

class VerifyOtpSubmitted extends AuthEvent {
  final String email; // <-- Added this to hold the current user session email context
  final String emailOtp;
  final String phoneOtp;

  const VerifyOtpSubmitted({
    required this.email, // <-- Added this required constructor parameter
    required this.emailOtp,
    required this.phoneOtp,
  });

  @override
  List<Object?> get props => [email, emailOtp, phoneOtp];
}