import 'package:aaas/home_screen.dart';
import 'package:aaas/login_screen.dart';
import 'package:aaas/signup_screen.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'hunxobedtvjpfwfefubf',
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Imh1bnhvYmVkdHZqcGZ3ZmVmdWJmIiwicm9sZSI6ImFub24iLCJpYXQiOjE3Njk3OTE1NDMsImV4cCI6MjA4NTM2NzU0M30.WhPqMglG1l90LqOIz6TbDWGEffWbTX5IYDQZ2-ILXG8',
  );

  runApp(const MyApp());
}

final supabase = Supabase.instance.client;

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
  initialRoute: '/login',
  routes: {
    '/login': (context) => const LoginScreen(),
    '/signup': (context) => const SignupScreen(),
    '/home': (context) => const HomeScreen(),
  },
);

  }
}
