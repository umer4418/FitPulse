import 'package:flutter/material.dart';

import 'app_routes.dart';

class StrengthTraining extends StatelessWidget {
  const StrengthTraining({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF002300),

      // ==========================================================
      // APP BAR
      // ==========================================================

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
          "Strength Training",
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
              if (value == "settings") {
                // Settings
              } else if (value == "help") {
                // Help
              }
            },

            itemBuilder: (context) => const [
              PopupMenuItem(
                value: "settings",
                child: Text("Settings"),
              ),

              PopupMenuItem(
                value: "help",
                child: Text("Help"),
              ),
            ],
          ),
        ],
      ),

      // ==========================================================
      // BODY
      // ==========================================================

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),

          child: Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,

            children: [

              // ====================================================
              // HEADER CARD
              // ====================================================

              Container(
                width: double.infinity,

                padding:
                const EdgeInsets.all(20),

                decoration:
                BoxDecoration(

                  gradient:
                  const LinearGradient(

                    colors: [
                      Color(0xFF176B2C),
                      Color(0xFF063A12),
                    ],

                    begin:
                    Alignment.topLeft,

                    end:
                    Alignment.bottomRight,
                  ),

                  borderRadius:
                  BorderRadius.circular(22),
                ),

                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,

                  children: [

                    Row(
                      children: [

                        Container(
                          width: 60,
                          height: 60,

                          decoration:
                          BoxDecoration(

                            color:
                            Colors.white12,

                            borderRadius:
                            BorderRadius.circular(
                              18,
                            ),
                          ),

                          child:
                          const Icon(

                            Icons.fitness_center,

                            color:
                            Colors.white,

                            size:
                            32,
                          ),
                        ),

                        const SizedBox(width: 15),

                        const Expanded(
                          child: Column(

                            crossAxisAlignment:
                            CrossAxisAlignment.start,

                            children: [

                              Text(
                                "Strength Training",
                                style:
                                TextStyle(
                                  color:
                                  Colors.white,
                                  fontSize:
                                  21,
                                  fontWeight:
                                  FontWeight.bold,
                                ),
                              ),

                              SizedBox(height: 5),

                              Text(
                                "Build muscle and improve your strength.",
                                style:
                                TextStyle(
                                  color:
                                  Colors.white70,
                                  fontSize:
                                  12,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    const Text(
                      "Focus on controlled movements, proper form "
                          "and gradually increasing resistance.",
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 13,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              // ====================================================
              // WORKOUT OVERVIEW
              // ====================================================

              const Text(
                "Workout Overview",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),

              Row(
                children: [

                  Expanded(
                    child: _overviewCard(
                      icon: Icons.timer,
                      value: "35",
                      title: "Minutes",
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: _overviewCard(
                      icon:
                      Icons.local_fire_department,
                      value: "320",
                      title: "Calories",
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: _overviewCard(
                      icon: Icons.fitness_center,
                      value: "6",
                      title: "Exercises",
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 25),

              // ====================================================
              // EXERCISES
              // ====================================================

              const Text(
                "Exercises",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),

              // EXERCISE 1

              _exerciseTile(
                number: "01",
                icon: Icons.fitness_center,
                title: "Barbell Squats",
                subtitle:
                "Legs • Glutes • Core",
                sets: "3 Sets",
                reps: "12 Reps",
              ),

              const SizedBox(height: 12),

              // EXERCISE 2

              _exerciseTile(
                number: "02",
                icon: Icons.fitness_center,
                title: "Bench Press",
                subtitle:
                "Chest • Shoulders • Triceps",
                sets: "3 Sets",
                reps: "10 Reps",
              ),

              const SizedBox(height: 12),

              // EXERCISE 3

              _exerciseTile(
                number: "03",
                icon: Icons.fitness_center,
                title: "Deadlift",
                subtitle:
                "Back • Legs • Glutes",
                sets: "3 Sets",
                reps: "8 Reps",
              ),

              const SizedBox(height: 12),

              // EXERCISE 4

              _exerciseTile(
                number: "04",
                icon: Icons.fitness_center,
                title: "Shoulder Press",
                subtitle:
                "Shoulders • Triceps",
                sets: "3 Sets",
                reps: "10 Reps",
              ),

              const SizedBox(height: 12),

              // EXERCISE 5

              _exerciseTile(
                number: "05",
                icon: Icons.fitness_center,
                title: "Bicep Curls",
                subtitle:
                "Biceps • Forearms",
                sets: "3 Sets",
                reps: "12 Reps",
              ),

              const SizedBox(height: 12),

              // EXERCISE 6

              _exerciseTile(
                number: "06",
                icon: Icons.fitness_center,
                title: "Tricep Pushdown",
                subtitle:
                "Triceps",
                sets: "3 Sets",
                reps: "12 Reps",
              ),

              const SizedBox(height: 25),

              // ====================================================
              // TIPS
              // ====================================================

              const Text(
                "Training Tips",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),

              _tipTile(
                icon: Icons.water_drop,
                title: "Stay Hydrated",
                description:
                "Drink enough water before, during and after your workout.",
              ),

              const SizedBox(height: 10),

              _tipTile(
                icon: Icons.accessibility_new,
                title: "Use Proper Form",
                description:
                "Focus on controlled movements and correct exercise technique.",
              ),

              const SizedBox(height: 10),

              _tipTile(
                icon: Icons.self_improvement,
                title: "Take Rest",
                description:
                "Give your muscles enough time to recover between workouts.",
              ),

              const SizedBox(height: 25),

              // ====================================================
              // START WORKOUT BUTTON
              // ====================================================

              SizedBox(
                width: double.infinity,

                child: ElevatedButton.icon(

                  onPressed: () {
                    ScaffoldMessenger.of(context)
                        .showSnackBar(
                      const SnackBar(
                        content: Text(
                          "Strength workout started!",
                        ),
                      ),
                    );
                  },

                  icon: const Icon(
                    Icons.play_arrow,
                    color: Colors.black,
                  ),

                  label: const Text(
                    "Start Strength Workout",
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),

                  style:
                  ElevatedButton.styleFrom(

                    backgroundColor:
                    Colors.lightGreen,

                    padding:
                    const EdgeInsets.symmetric(
                      vertical: 16,
                    ),

                    shape:
                    RoundedRectangleBorder(
                      borderRadius:
                      BorderRadius.circular(25),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),

      // ==========================================================
      // BOTTOM APP BAR
      // ==========================================================

      bottomNavigationBar:
      BottomAppBar(

        color:
        const Color(0xFF373737),

        shape:
        const CircularNotchedRectangle(),

        notchMargin:
        8,

        child:
        SizedBox(

          height: 70,

          child:
          Row(

            mainAxisAlignment:
            MainAxisAlignment.spaceAround,

            children: [

              // HOME

              GestureDetector(

                onTap: () {

                  Navigator.pushNamed(
                    context,
                    AppRoutes.home,
                  );
                },

                child:
                Column(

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

              // WORKOUT

              GestureDetector(

                onTap: () {

                  Navigator.pushNamed(
                    context,
                    AppRoutes.workout,
                  );
                },

                child:
                Column(

                  mainAxisAlignment:
                  MainAxisAlignment.center,

                  children: const [

                    Icon(
                      Icons.fitness_center,
                      color: Colors.green,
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

              // CENTER SPACE

              const SizedBox(
                width: 60,
              ),

              // MEAL

              GestureDetector(

                onTap: () {

                  Navigator.pushNamed(
                    context,
                    AppRoutes.meal,
                  );
                },

                child:
                Column(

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

              // PROFILE

              GestureDetector(

                onTap: () {

                  Navigator.pushNamed(
                    context,
                    AppRoutes.profile,
                  );
                },

                child:
                Column(

                  mainAxisAlignment:
                  MainAxisAlignment.center,

                  children: const [

                    Icon(
                      Icons.person,
                      color: Colors.white,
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

      // ==========================================================
      // CENTER CHART BUTTON
      // ==========================================================

      floatingActionButton:
      FloatingActionButton(

        onPressed: () {},

        backgroundColor:
        Colors.lightGreen,

        elevation:
        5,

        shape:
        RoundedRectangleBorder(
          borderRadius:
          BorderRadius.circular(30),
        ),

        child:
        const Icon(
          Icons.bar_chart,
          color: Colors.white,
          size: 38,
        ),
      ),

      floatingActionButtonLocation:
      FloatingActionButtonLocation.centerDocked,
    );
  }

  // ============================================================
  // OVERVIEW CARD
  // ============================================================

  Widget _overviewCard({
    required IconData icon,
    required String value,
    required String title,
  }) {

    return Container(
      height: 105,

      padding:
      const EdgeInsets.all(12),

      decoration:
      BoxDecoration(

        color:
        const Color(0xFF2B2B2B),

        borderRadius:
        BorderRadius.circular(18),
      ),

      child:
      Column(

        mainAxisAlignment:
        MainAxisAlignment.center,

        children: [

          Icon(
            icon,
            color:
            Colors.lightGreen,
            size:
            25,
          ),

          const SizedBox(height: 7),

          Text(
            value,
            style:
            const TextStyle(
              color:
              Colors.white,
              fontSize:
              18,
              fontWeight:
              FontWeight.bold,
            ),
          ),

          const SizedBox(height: 2),

          Text(
            title,
            style:
            const TextStyle(
              color:
              Colors.grey,
              fontSize:
              11,
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // EXERCISE TILE
  // ============================================================

  Widget _exerciseTile({
    required String number,
    required IconData icon,
    required String title,
    required String subtitle,
    required String sets,
    required String reps,
  }) {

    return Container(
      width:
      double.infinity,

      padding:
      const EdgeInsets.all(15),

      decoration:
      BoxDecoration(

        color:
        const Color(0xFF2B2B2B),

        borderRadius:
        BorderRadius.circular(18),
      ),

      child:
      Row(

        children: [

          // NUMBER

          Container(

            width:
            42,

            height:
            42,

            alignment:
            Alignment.center,

            decoration:
            BoxDecoration(

              color:
              Colors.green.withOpacity(
                0.15,
              ),

              borderRadius:
              BorderRadius.circular(12),
            ),

            child:
            Text(

              number,

              style:
              const TextStyle(

                color:
                Colors.lightGreen,

                fontWeight:
                FontWeight.bold,

                fontSize:
                13,
              ),
            ),
          ),

          const SizedBox(width: 12),

          // ICON

          Container(

            width:
            50,

            height:
            50,

            decoration:
            BoxDecoration(

              color:
              const Color(0xFF001500),

              borderRadius:
              BorderRadius.circular(14),
            ),

            child:
            Icon(

              icon,

              color:
              Colors.lightGreen,

              size:
              25,
            ),
          ),

          const SizedBox(width: 12),

          // TEXT

          Expanded(

            child:
            Column(

              crossAxisAlignment:
              CrossAxisAlignment.start,

              children: [

                Text(

                  title,

                  style:
                  const TextStyle(

                    color:
                    Colors.white,

                    fontSize:
                    15,

                    fontWeight:
                    FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 4),

                Text(

                  subtitle,

                  style:
                  const TextStyle(

                    color:
                    Colors.grey,

                    fontSize:
                    11,
                  ),
                ),

                const SizedBox(height: 7),

                Row(

                  children: [

                    Text(

                      sets,

                      style:
                      const TextStyle(

                        color:
                        Colors.white70,

                        fontSize:
                        11,
                      ),
                    ),

                    const SizedBox(width: 12),

                    Text(

                      reps,

                      style:
                      const TextStyle(

                        color:
                        Colors.white70,

                        fontSize:
                        11,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const Icon(

            Icons.arrow_forward_ios,

            color:
            Colors.grey,

            size:
            15,
          ),
        ],
      ),
    );
  }

  // ============================================================
  // TRAINING TIP
  // ============================================================

  Widget _tipTile({
    required IconData icon,
    required String title,
    required String description,
  }) {

    return Container(

      width:
      double.infinity,

      padding:
      const EdgeInsets.all(15),

      decoration:
      BoxDecoration(

        color:
        const Color(0xFF001500),

        borderRadius:
        BorderRadius.circular(18),
      ),

      child:
      Row(

        crossAxisAlignment:
        CrossAxisAlignment.start,

        children: [

          Container(

            width:
            45,

            height:
            45,

            decoration:
            BoxDecoration(

              color:
              Colors.green.withOpacity(
                0.15,
              ),

              borderRadius:
              BorderRadius.circular(13),
            ),

            child:
            Icon(

              icon,

              color:
              Colors.lightGreen,

              size:
              23,
            ),
          ),

          const SizedBox(width: 13),

          Expanded(

            child:
            Column(

              crossAxisAlignment:
              CrossAxisAlignment.start,

              children: [

                Text(

                  title,

                  style:
                  const TextStyle(

                    color:
                    Colors.white,

                    fontSize:
                    14,

                    fontWeight:
                    FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 5),

                Text(

                  description,

                  style:
                  const TextStyle(

                    color:
                    Colors.grey,

                    fontSize:
                    11,

                    height:
                    1.4,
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