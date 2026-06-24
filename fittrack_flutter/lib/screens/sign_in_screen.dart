import 'package:flutter/material.dart';

class SignInScreen extends StatelessWidget {
  final Widget child;
  const SignInScreen({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    // Simply pass through the child interface with no interference
    return child;
  }
}