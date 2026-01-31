import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  bool isLogin = true;

  final TextEditingController idController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 58, 57, 57),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 40),

              /// TITLE
              Text(
                isLogin ? "Login!" : "Register!",
                style: const TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                  color: Colors.cyanAccent,
                ),
              ),

              const SizedBox(height: 8),

              /// SUBTITLE
              Text(
                isLogin ? "Welcome back" : "Create your account",
                style: const TextStyle(
                  fontSize: 18,
                  color: Colors.white70,
                ),
              ),

              const SizedBox(height: 40),

              /// ENROLLMENT / EMAIL FIELD
              _inputField(
                controller: idController,
                hint: "Email ID",
              ),

              const SizedBox(height: 16),

              /// PASSWORD FIELD
              _inputField(
                controller: passwordController,
                hint: "Password",
                isPassword: true,
              ),

              const SizedBox(height: 30),

              /// SIGN IN BUTTON
              GestureDetector(
                  onTap: () async {
  final supabase = Supabase.instance.client;

  try {
    if (isLogin) {
      // 🔐 LOGIN
      await supabase.auth.signInWithPassword(
        email: idController.text.trim(),
        password: passwordController.text.trim(),
      );
    } else {
      // 🆕 SIGN UP
      await supabase.auth.signUp(
        email: idController.text.trim(),
        password: passwordController.text.trim(),
      );
    }

    // ✅ SUCCESS → GO TO HOME
    // ignore: use_build_context_synchronously
    Navigator.pushReplacementNamed(context, '/home');
  } catch (e) {
    // ❌ ERROR
    // ignore: use_build_context_synchronously
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(e.toString())),
    );
  }

                },
                child: Container(
                  height: 55,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),
                    color: Colors.cyanAccent,
                  ),
                  child: Center(
                    child: Text(
                      isLogin ? "Sign In" : "Sign Up",
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 24),

              /// SWITCH LOGIN / REGISTER
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    isLogin
                        ? "Don't have an account? "
                        : "Already have an account? ",
                    style: const TextStyle(color: Colors.white70),
                  ),
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        isLogin = !isLogin;
                      });
                    },
                    child: Text(
                      isLogin ? "Register here" : "Login here",
                      style: const TextStyle(
                        color: Colors.cyanAccent,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 40),

        
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFF1E1E1E),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Center(
                  child: Text(
                    "Your one-stop solution for all\nyour event managing needs!",
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white70),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              /// COPYRIGHT
              const Center(
                child: Text(
                  "copyright A3S",
                  style: TextStyle(color: Colors.white38),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// REUSABLE INPUT FIELD
  Widget _inputField({
    required TextEditingController controller,
    required String hint,
    bool isPassword = false,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(14),
      ),
      child: TextField(
        controller: controller,
        obscureText: isPassword,
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
          hintText: hint,
          hintStyle: const TextStyle(color: Colors.white38),
          border: InputBorder.none,
        ),
      ),
    );
  }
}
