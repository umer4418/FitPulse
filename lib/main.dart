import 'package:flutter/material.dart';
import 'app_routes.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      title: 'DOMS Brunch',

      // ---------------- THEME ----------------
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.green,
        ),
        useMaterial3: true,
      ),

      // ---------------- INITIAL PAGE ----------------
      initialRoute: AppRoutes.home,

      // ---------------- ROUTES ----------------
      routes: AppRoutes.routes,
    );
  }
}