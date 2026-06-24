import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/auth_bloc.dart';
import '../bloc/auth_event.dart';
import '../bloc/auth_state.dart';

class VerifyScreen extends StatefulWidget {
  final String email; // <-- 1. Holds the email forwarded from registration

  const VerifyScreen({super.key, required this.email}); // <-- 2. Accepts it in the constructor

  @override
  State<VerifyScreen> createState() => _VerifyScreenState();
}

class _VerifyScreenState extends State<VerifyScreen> {
  final _emailOtpController = TextEditingController();
  final _phoneOtpController = TextEditingController();

  @override
  void dispose() {
    _emailOtpController.dispose();
    _phoneOtpController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Dual-Channel Verification')),
      body: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is VerificationSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Account fully verified! Opening Dashboard...'), backgroundColor: Colors.green),
            );
            Navigator.pushNamedAndRemoveUntil(context, '/home', (route) => false);
          }
          if (state is AuthFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.error), backgroundColor: Colors.redAccent),
            );
          }
        },
        builder: (context, state) {
          if (state is AuthLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'We sent verification codes to: ${widget.email}', 
                  style: TextStyle(color: Colors.grey[600], fontWeight: FontWeight.bold)
                ),
                const SizedBox(height: 24),
                TextField(
                  controller: _emailOtpController,
                  decoration: const InputDecoration(labelText: '6-Digit Email OTP', border: OutlineInputBorder()),
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: _phoneOtpController,
                  decoration: const InputDecoration(labelText: '6-Digit Phone OTP', border: OutlineInputBorder()),
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(minimumSize: const Size.fromHeight(50)),
                  onPressed: () {
                    context.read<AuthBloc>().add(VerifyOtpSubmitted(
                      email: widget.email,
                      emailOtp: _emailOtpController.text.trim(),
                      phoneOtp: _phoneOtpController.text.trim(),
                    ));
                  },
                  child: const Text('Verify and Activate'),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
