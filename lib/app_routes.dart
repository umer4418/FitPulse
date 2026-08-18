import 'package:flutter/material.dart';
import 'app_routes.dart';

import 'home.dart';
import 'workout.dart';
import 'meal.dart';
import 'profile.dart';

class AppRoutes {
  // Route names
  static const String home = '/';
  static const String workout = '/workout';
  static const String meal = '/meal';
  static const String profile = '/profile';

  // All application routes
  static Map<String, WidgetBuilder> routes = {
    home: (context) => const Home(),
    workout: (context) => const Workout(),
    meal: (context) => const Meal(),
    profile: (context) => const Profile(),
  };
}