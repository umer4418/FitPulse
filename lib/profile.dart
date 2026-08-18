import 'package:flutter/material.dart';
import 'app_routes.dart';

class Profile extends StatelessWidget {
  const Profile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF002300),

      // =====================================================
      // APP BAR
      // =====================================================
      appBar: AppBar(
        backgroundColor: const Color(0xFF002300),
        elevation: 0,

        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: Colors.grey,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),

        title: const Text(
          "Profile",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),

        centerTitle: true,

        actions: [
          PopupMenuButton<String>(
            icon: const Icon(
              Icons.more_vert,
              color: Colors.white,
            ),
            onSelected: (value) {
              if (value == 'settings') {
                // Settings
              } else if (value == 'logout') {
                // Logout
              }
            },
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'settings',
                child: Text("Settings"),
              ),
              const PopupMenuItem(
                value: 'logout',
                child: Text("Logout"),
              ),
            ],
          ),
        ],
      ),

      // =====================================================
      // BODY
      // =====================================================
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),

          child: Column(
            children: [

              // =================================================
              // PROFILE HEADER
              // =================================================

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),

                decoration: BoxDecoration(
                  color: const Color(0xFF001500),
                  borderRadius: BorderRadius.circular(25),
                ),

                child: Column(
                  children: [

                    // Profile picture
                    Stack(
                      children: [

                        Container(
                          width: 105,
                          height: 105,

                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: Colors.lightGreen,
                              width: 3,
                            ),
                          ),

                          child: const CircleAvatar(
                            backgroundColor: Color(0xFF2B2B2B),
                            child: Icon(
                              Icons.person,
                              color: Colors.white,
                              size: 60,
                            ),
                          ),
                        ),

                        Positioned(
                          bottom: 0,
                          right: 0,

                          child: Container(
                            width: 34,
                            height: 34,

                            decoration: BoxDecoration(
                              color: Colors.lightGreen,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: const Color(0xFF001500),
                                width: 3,
                              ),
                            ),

                            child: const Icon(
                              Icons.edit,
                              color: Colors.black,
                              size: 17,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 15),

                    const Text(
                      "Umer",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 5),

                    const Text(
                      "Fitness Enthusiast",
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 14,
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Edit Profile button
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {},

                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.lightGreen,
                          foregroundColor: Colors.black,

                          padding: const EdgeInsets.symmetric(
                            vertical: 13,
                          ),

                          shape: RoundedRectangleBorder(
                            borderRadius:
                            BorderRadius.circular(25),
                          ),
                        ),

                        child: const Text(
                          "Edit Profile",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              // =================================================
              // FITNESS STATISTICS
              // =================================================

              Align(
                alignment: Alignment.centerLeft,
                child: const Text(
                  "Fitness Statistics",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 15),

              Row(
                children: [

                  Expanded(
                    child: _statCard(
                      icon: Icons.fitness_center,
                      value: "24",
                      title: "Workouts",
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: _statCard(
                      icon: Icons.local_fire_department,
                      value: "8.4K",
                      title: "Calories",
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              Row(
                children: [

                  Expanded(
                    child: _statCard(
                      icon: Icons.timer,
                      value: "18h",
                      title: "Workout Time",
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: _statCard(
                      icon: Icons.trending_up,
                      value: "12",
                      title: "Day Streak",
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 25),

              // =================================================
              // PERSONAL INFORMATION
              // =================================================

              Align(
                alignment: Alignment.centerLeft,
                child: const Text(
                  "Personal Information",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 15),

              _infoTile(
                icon: Icons.person_outline,
                title: "Full Name",
                value: "Umer",
              ),

              const SizedBox(height: 10),

              _infoTile(
                icon: Icons.email_outlined,
                title: "Email",
                value: "umer@example.com",
              ),

              const SizedBox(height: 10),

              _infoTile(
                icon: Icons.calendar_today,
                title: "Age",
                value: "24 Years",
              ),

              const SizedBox(height: 10),

              _infoTile(
                icon: Icons.height,
                title: "Height",
                value: "175 cm",
              ),

              const SizedBox(height: 10),

              _infoTile(
                icon: Icons.monitor_weight_outlined,
                title: "Weight",
                value: "70 kg",
              ),

              const SizedBox(height: 25),

              // =================================================
              // GOAL
              // =================================================

              Align(
                alignment: Alignment.centerLeft,
                child: const Text(
                  "Fitness Goal",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 15),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),

                decoration: BoxDecoration(
                  color: const Color(0xFF2B2B2B),
                  borderRadius: BorderRadius.circular(20),
                ),

                child: Row(
                  children: [

                    Container(
                      width: 55,
                      height: 55,

                      decoration: BoxDecoration(
                        color: Colors.green.withOpacity(0.15),
                        borderRadius:
                        BorderRadius.circular(16),
                      ),

                      child: const Icon(
                        Icons.track_changes,
                        color: Colors.lightGreen,
                        size: 30,
                      ),
                    ),

                    const SizedBox(width: 15),

                    const Expanded(
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.start,
                        children: [

                          Text(
                            "Build Muscle",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          SizedBox(height: 5),

                          Text(
                            "Focus on strength and muscle growth",
                            style: TextStyle(
                              color: Colors.grey,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const Icon(
                      Icons.arrow_forward_ios,
                      color: Colors.grey,
                      size: 16,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),
            ],
          ),
        ),
      ),

      // =====================================================
      // BOTTOM APP BAR
      // =====================================================
      bottomNavigationBar: BottomAppBar(
        color: const Color(0xFF373737),
        shape: const CircularNotchedRectangle(),
        notchMargin: 8,

        child: SizedBox(
          height: 70,

          child: Row(
            mainAxisAlignment:
            MainAxisAlignment.spaceAround,

            children: [

              // =================================================
              // HOME
              // =================================================

              GestureDetector(
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    AppRoutes.home,
                  );
                },

                child: Column(
                  mainAxisAlignment:
                  MainAxisAlignment.center,

                  children: const [

                    Icon(
                      Icons.home,
                      color: Colors.white,
                    ),

                    Text(
                      "Home",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),

              // =================================================
              // WORKOUT
              // =================================================

              GestureDetector(
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    AppRoutes.workout,
                  );
                },

                child: Column(
                  mainAxisAlignment:
                  MainAxisAlignment.center,

                  children: const [

                    Icon(
                      Icons.fitness_center,
                      color: Colors.white,
                    ),

                    Text(
                      "Workout",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),

              // Center space
              const SizedBox(
                width: 60,
              ),

              // =================================================
              // MEAL
              // =================================================

              GestureDetector(
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    AppRoutes.meal,
                  );
                },

                child: Column(
                  mainAxisAlignment:
                  MainAxisAlignment.center,

                  children: const [

                    Icon(
                      Icons.restaurant,
                      color: Colors.white,
                    ),

                    Text(
                      "Meal",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),

              // =================================================
              // PROFILE
              // =================================================

              GestureDetector(
                onTap: () {
                  // Already on Profile
                },

                child: Column(
                  mainAxisAlignment:
                  MainAxisAlignment.center,

                  children: const [

                    Icon(
                      Icons.person,
                      color: Colors.green,
                    ),

                    Text(
                      "Profile",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),

      // =====================================================
      // CENTER CHART BUTTON
      // =====================================================

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Chart button action
        },

        backgroundColor: Colors.lightGreen,

        elevation: 5,

        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
        ),

        child: const Icon(
          Icons.bar_chart,
          color: Colors.white,
          size: 38,
        ),
      ),

      floatingActionButtonLocation:
      FloatingActionButtonLocation.centerDocked,
    );
  }

  // =========================================================
  // STAT CARD
  // =========================================================

  Widget _statCard({
    required IconData icon,
    required String value,
    required String title,
  }) {
    return Container(
      height: 125,
      padding: const EdgeInsets.all(15),

      decoration: BoxDecoration(
        color: const Color(0xFF2B2B2B),
        borderRadius: BorderRadius.circular(20),
      ),

      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,

        children: [

          Icon(
            icon,
            color: Colors.lightGreen,
            size: 28,
          ),

          const Spacer(),

          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 3),

          Text(
            title,
            style: const TextStyle(
              color: Colors.grey,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  // =========================================================
  // INFORMATION TILE
  // =========================================================

  Widget _infoTile({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(15),

      decoration: BoxDecoration(
        color: const Color(0xFF2B2B2B),
        borderRadius: BorderRadius.circular(17),
      ),

      child: Row(
        children: [

          Icon(
            icon,
            color: Colors.lightGreen,
            size: 25,
          ),

          const SizedBox(width: 15),

          Expanded(
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,

              children: [

                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 11,
                  ),
                ),

                const SizedBox(height: 3),

                Text(
                  value,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),

          const Icon(
            Icons.arrow_forward_ios,
            color: Colors.grey,
            size: 14,
          ),
        ],
      ),
    );
  }
}