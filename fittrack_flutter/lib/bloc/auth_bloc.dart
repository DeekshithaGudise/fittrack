import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fittrack_client/fittrack_client.dart';
import '../main.dart'; 
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc() : super(AuthInitial()) {
    
    // 1. Handler for User Registration
    on<RegisterSubmitted>((event, emit) async {
      emit(AuthLoading());
      try {
        var user = User(
          name: event.name,
          email: event.email,
          phone: event.phone,
          passwordHash: event.password,
          emailVerified: false,
          phoneVerified: false,
        );

        await client.auth.registerUser(user);
        
        emit(RegistrationSuccessPendingVerification());
      } catch (e) {
        emit(AuthFailure(e.toString()));
      }
    });

    // 2. Handler for Dual-Channel OTP Verification
    on<VerifyOtpSubmitted>((event, emit) async {
      emit(AuthLoading());
      try {
        // Look up the database row explicitly matching the UI context email parameters
        bool isVerified = await client.auth.verifyOtp(
          event.email,
          event.emailOtp,
          event.phoneOtp,
        );

        if (isVerified) {
          emit(VerificationSuccess());
        } else {
          emit(AuthFailure("Invalid or expired security credentials. Please try again."));
        }
      } catch (e) {
        emit(AuthFailure(e.toString()));
      }
    });
  }
}