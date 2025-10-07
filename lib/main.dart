import 'package:flutter/material.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';
import 'screens/register_screen.dart';
import 'screens/places_screen.dart';
import 'screens/ticket_screen.dart';

void main() {
  runApp(const GujaratTouristGuide());
}

class GujaratTouristGuide extends StatelessWidget {
  const GujaratTouristGuide({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gujarat Tourist Guide',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.orange,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.orange),
      ),
      initialRoute: '/login',
      routes: {
        '/login': (context) => const LoginScreen(),
        '/register': (context) => const RegisterScreen(),
        '/home': (context) => const HomeScreen(),
        '/places': (context) => const PlacesScreen(),
        '/tickets': (context) => const TicketScreen(),
      },
    );
  }
}