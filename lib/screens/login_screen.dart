import 'package:flutter/material.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  Widget pixelInput(String hint, {bool obscure = false}) {
    return TextField(
      obscureText: obscure,
      decoration: InputDecoration(
        hintText: hint,
        filled: true,
        fillColor: const Color(0xFFFFFFFF),
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        enabledBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: Colors.black, width: 3),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: Colors.black, width: 3),
        ),
      ),
    );
  }

  Widget pixelButton(String text, {bool filled = true}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
        color: filled ? const Color(0xFFFF6B8A) : Colors.white,
        border: Border.all(color: Colors.black, width: 3),
      ),
      child: Center(
        child: Text(
          text,
          style: TextStyle(
            color: filled ? Colors.white : Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                "WELCOME BACK ❤️",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1,
                ),
              ),

              const SizedBox(height: 10),

              const Text("login to continue"),

              const SizedBox(height: 25),

              pixelInput("Email"),

              const SizedBox(height: 15),

              pixelInput("Password", obscure: true),

              const SizedBox(height: 20),

              pixelButton("LOGIN"),

              const SizedBox(height: 15),

              const Text("or"),

              const SizedBox(height: 15),

              pixelButton("LOGIN WITH GOOGLE", filled: false),

              const SizedBox(height: 20),

              const Text("don't have an account? signup"),
            ],
          ),
        ),
      ),
    );
  }
}
