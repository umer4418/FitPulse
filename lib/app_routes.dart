import 'package:domsbrunch/cardio.dart';
import 'package:domsbrunch/graph.dart';
import 'package:domsbrunch/profile_view.dart';
import 'package:domsbrunch/yoga.dart';
import 'package:domsbrunch/graph.dart';
import 'package:flutter/material.dart';

import 'home.dart';
import 'workout.dart';
import 'meal.dart';
import 'profile.dart';
import 'strength_training.dart';
import 'contact_form.dart';
import 'profile.dart';


class AppRoutes {
  // ==========================================================
  // ROUTE NAMES
  // ==========================================================

  static const String home = '/';
  static const String workout = '/workout';
  static const String meal = '/meal';
  static const String profile = '/profile';
  static const String strengthTraining =
      '/strength_training';
  static const String cardio = '/cardio';
  static const String yoga = '/yoga';
  static const String graph = '/graph';
  static const String contact_form = '/contact_form';
  static const String profile_view = '/profile_view';

  static Map<String, WidgetBuilder> routes = {
    home: (context) => const Home(),
    workout: (context) => const Workout(),
    meal: (context) => const Meal(),
    profile: (context) => const Profile(),
    strengthTraining: (context) =>
    const StrengthTraining(),
    cardio: (context) => const CardioPage(),
    yoga: (context) => const YogaPage(),
    graph: (context) => const GraphPage(),
    contact_form: (context) => const ContactForm(),
    profile_view: (context) => const ProfileView(),
  };
}