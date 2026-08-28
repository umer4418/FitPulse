import 'package:flutter/material.dart';

import 'home.dart';
import 'workout.dart';
import 'meal.dart';
import 'profile.dart';
import 'strength_training.dart';
import 'cardio.dart';
import 'yoga.dart';
import 'graph.dart';
import 'contact_form.dart';
import 'profile_view.dart';
import 'login.dart';
import 'Signup.dart';

class AppRoutes {
  // ROUTE NAMES

  static const String home = '/';
  static const String login = '/login';
  static const String workout = '/workout';
  static const String meal = '/meal';
  static const String profile = '/profile';
  static const String strengthTraining = '/strength_training';
  static const String cardio = '/cardio';
  static const String yoga = '/yoga';
  static const String graph = '/graph';
  static const String contactForm = '/contact_form';
  static const String profileView = '/profile_view';
  static const String signup = '/sign_up';


  // ROUTES

  static final Map<String, WidgetBuilder> routes = {
    home: (context) => const Home(),

    login: (context) => const Login(),
    signup: (context) => const Signup(),

    workout: (context) => const Workout(),
    meal: (context) => const Meal(),
    profile: (context) => const Profile(),

    strengthTraining: (context) => const StrengthTraining(),
    cardio: (context) => const CardioPage(),
    yoga: (context) => const YogaPage(),

    graph: (context) => const GraphPage(),
    contactForm: (context) => const ContactForm(),
    profileView: (context) => const ProfileView(),
  };
}