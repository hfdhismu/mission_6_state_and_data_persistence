import 'package:flutter/material.dart';
import 'pages/login_page.dart';
import 'pages/register_page.dart';
import 'pages/home_page.dart';
import 'pages/trip_detail_page.dart';
import 'pages/booking_page.dart';
import 'pages/welcome_page.dart';

void main() {
  runApp(const WanderlyApp());
}

class WanderlyApp extends StatelessWidget {
  const WanderlyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Wanderly',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Urbanist',
        scaffoldBackgroundColor: const Color(0xFFDBF7FF),
        primaryColor: const Color(0xFF2F4BB9),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF808EE4),
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const WelcomePage(),
        '/login': (context) => const LoginPage(),
        '/register': (context) => const RegisterPage(),
        '/home': (context) => const HomePage(),
        '/detail': (context) => const TripDetailPage(),
        '/booking': (context) => const BookingPage(),
      },
    );
  }
}
