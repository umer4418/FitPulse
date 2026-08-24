import 'dart:io';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'app_routes.dart';

class ProfileView extends StatefulWidget {
  const ProfileView({super.key});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  String firstName = "";
  String lastName = "";
  String email = "";
  String phone = "";
  String gender = "";
  String fitnessGoal = "";
  String height = "";
  String weight = "";
  String message = "";
  String imagePath = "";

  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadProfileData();
  }

  Future<void> loadProfileData() async {
    final SharedPreferences prefs =
    await SharedPreferences.getInstance();

    setState(() {
      firstName = prefs.getString('firstName') ?? "";
      lastName = prefs.getString('lastName') ?? "";
      email = prefs.getString('email') ?? "";
      phone = prefs.getString('phone') ?? "";
      gender = prefs.getString('gender') ?? "";
      fitnessGoal = prefs.getString('fitnessGoal') ?? "";
      height = prefs.getString('height') ?? "";
      weight = prefs.getString('weight') ?? "";
      message = prefs.getString('message') ?? "";
      imagePath = prefs.getString('profileImage') ?? "";

      isLoading = false;
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "My Profile",
        ),
        centerTitle: true,
      ),

      body: isLoading
          ? const Center(
        child: CircularProgressIndicator(),
      )
          : SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [

            CircleAvatar(
              radius: 65,

              backgroundColor: Colors.grey,

              backgroundImage:
              imagePath.isNotEmpty &&
                  File(imagePath).existsSync()
                  ? FileImage(
                File(imagePath),
              )
                  : null,

              child:
              imagePath.isEmpty || !File(imagePath).existsSync()
                  ? const Icon(
                Icons.person,
                size: 70,
                color: Colors.white,
              )
                  : null,
            ),

            const SizedBox(height: 25),

            Text(
              "$firstName $lastName",
              style: const TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 25),



            _profileItem(
              icon: Icons.email,
              title: "Email",
              value: email,
            ),

            _profileItem(
              icon: Icons.phone,
              title: "Phone",
              value: phone,
            ),

            _profileItem(
              icon: Icons.person,
              title: "Gender",
              value: gender,
            ),

            _profileItem(
              icon: Icons.fitness_center,
              title: "Fitness Goal",
              value: fitnessGoal,
            ),

            _profileItem(
              icon: Icons.height,
              title: "Height",
              value: "$height cm",
            ),

            _profileItem(
              icon: Icons.monitor_weight,
              title: "Weight",
              value: "$weight kg",
            ),

            _profileItem(
              icon: Icons.message,
              title: "Message",
              value: message,
            ),
          ],
        ),
      ),
    );
  }


  Widget _profileItem({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: Colors.grey.shade300,
        ),
      ),

      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [

          // ICON
          Container(
            width: 45,
            height: 45,

            decoration: BoxDecoration(
              color: Colors.green.withOpacity(0.15),
              borderRadius: BorderRadius.circular(12),
            ),

            child: Icon(
              icon,
              color: Colors.green,
            ),
          ),

          const SizedBox(width: 15),

          // TEXT
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [

                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 13,
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  value.isEmpty ? "Not provided" : value,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}