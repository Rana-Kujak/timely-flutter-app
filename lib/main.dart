import 'package:flutter/material.dart';
import 'package:timely/appointment/presentation/screens/appointment_screen.dart';
import 'package:timely/features/auth/presentation/screens/home_screen.dart';
import 'package:timely/features/auth/presentation/screens/login_screen.dart';
import 'package:timely/features/auth/presentation/screens/register_screen.dart';
import 'package:timely/features/auth/presentation/screens/welcome_screen.dart';
import 'package:timely/services/presentation/screens/services_list_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const HomeScreen(),
    );
  }
}