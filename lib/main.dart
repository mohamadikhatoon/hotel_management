import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'Models/views/splash_screen.dart';
import 'providers/room_provider.dart';
import 'providers/customer_provider.dart';
import 'providers/booking_provider.dart';
import 'views/splash_screen.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => RoomProvider()),
        ChangeNotifierProvider(create: (_) => CustomerProvider()),
        ChangeNotifierProvider(create: (_) => BookingProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Hotel Management App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF4A3AFF)),
        useMaterial3: true,
      ),
      home: const SplashScreen(),
    );
  }
}