import 'package:fittrack_client/fittrack_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:serverpod_flutter/serverpod_flutter.dart';

import 'bloc/auth_bloc.dart';
import 'screens/register_screen.dart';
import 'screens/verify_screen.dart';

// Global pointer to your Serverpod Client instance
late Client client;

void main() async {
  // Ensure Flutter engine bindings are established before network configurations
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize connection mapping to your live local Serverpod engine running on port 8080
  client = Client('http://localhost:8080/')
    ..connectivityMonitor = FlutterConnectivityMonitor();

  runApp(const FitTrackApp());
}

class FitTrackApp extends StatelessWidget {
  const FitTrackApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      // Instantiates the AuthBloc engine globally across the entire widget lifecycle tree
      create: (context) => AuthBloc(),
      child: MaterialApp(
        title: 'FitTrack Auth',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
          useMaterial3: true,
        ),
        // Define clean application layout navigation routes
        initialRoute: '/register',
        routes: {
          '/register': (context) => const RegisterScreen(),
          '/verify': (context) {
            // Dynamically extracts the explicit email string arguments if passed via the router stack
            final args = ModalRoute.of(context)?.settings.arguments as String? ?? '';
            return VerifyScreen(email: args);
          },
          '/home': (context) => const HomeScreen(),
        },
      ),
    );
  }
}

// Temporary placeholder screen for successful verification landing redirect
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('FitTrack Dashboard')),
      body: const Center(
        child: Text(
          'Welcome to FitTrack! Dynamic 2FA Active. 🏋️‍♂️',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}