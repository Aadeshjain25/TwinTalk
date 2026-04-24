import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'screens/splash_screen.dart'; // ✅ IMPORTANT
import 'widgets/app_background.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: false,
        textTheme: GoogleFonts.nunitoTextTheme(),
      ),
      builder: (context, child) {
        return AppBackground(child: child ?? const SizedBox.shrink());
      },
      home: SplashScreen(), // ✅ Now it works
    );
  }
}
