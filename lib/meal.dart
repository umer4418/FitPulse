import 'package:flutter/material.dart';

class Meal extends StatelessWidget {
  const Meal({super.key});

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
          "Meals",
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
                // Settings action
              } else if (value == 'help') {
                // Help action
              }
            },
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'settings',
                child: Text('Settings'),
              ),
              const PopupMenuItem(
                value: 'help',
                child: Text('Help'),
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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // =================================================
              // HEADING
              // =================================================

              const Text(
                "Today's Meals",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 6),

              const Text(
                "Eat healthy, stay strong and reach your goals.",
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 14,
                ),
              ),

              const SizedBox(height: 20),

              // =================================================
              // CALORIES CARD
              // =================================================

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),

                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFF176B2C),
                      Color(0xFF063A12),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(22),
                ),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    Row(
                      mainAxisAlignment:
                      MainAxisAlignment.spaceBetween,
                      children: [

                        const Text(
                          "Daily Calories",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: Colors.white12,
                            borderRadius:
                            BorderRadius.circular(15),
                          ),
                          child: const Icon(
                            Icons.local_fire_department,
                            color: Colors.orange,
                            size: 28,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 15),

                    const Row(
                      crossAxisAlignment:
                      CrossAxisAlignment.end,
                      children: [

                        Text(
                          "1,280",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        SizedBox(width: 6),

                        Padding(
                          padding: EdgeInsets.only(bottom: 5),
                          child: Text(
                            "/ 2,000 kcal",
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 15),

                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: const LinearProgressIndicator(
                        value: 0.64,
                        minHeight: 9,
                        backgroundColor: Colors.white24,
                        valueColor:
                        AlwaysStoppedAnimation<Color>(
                          Colors.lightGreenAccent,
                        ),
                      ),
                    ),

                    const SizedBox(height: 8),

                    const Text(
                      "720 kcal remaining",
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              // =================================================
              // MEAL CATEGORIES
              // =================================================

              const Text(
                "Meal Categories",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),

              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [

                    _categoryCard(
                      icon: Icons.free_breakfast,
                      title: "Breakfast",
                    ),

                    _categoryCard(
                      icon: Icons.lunch_dining,
                      title: "Lunch",
                    ),

                    _categoryCard(
                      icon: Icons.dinner_dining,
                      title: "Dinner",
                    ),

                    _categoryCard(
                      icon: Icons.apple,
                      title: "Snacks",
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              // =================================================
              // BREAKFAST
              // =================================================

              const Text(
                "Breakfast",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),

              _mealCard(
                icon: Icons.egg_alt,
                title: "Protein Breakfast",
                description:
                "Eggs, avocado and whole grain toast",
                calories: "420 kcal",
                protein: "28g protein",
              ),

              const SizedBox(height: 15),

              // =================================================
              // LUNCH
              // =================================================

              const Text(
                "Lunch",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),

              _mealCard(
                icon: Icons.rice_bowl,
                title: "Grilled Chicken Bowl",
                description:
                "Grilled chicken, rice and fresh vegetables",
                calories: "560 kcal",
                protein: "42g protein",
              ),

              const SizedBox(height: 15),

              // =================================================
              // DINNER
              // =================================================

              const Text(
                "Dinner",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),

              _mealCard(
                icon: Icons.set_meal,
                title: "Thai Seafood Medley",
                description:
                "Shrimp, mussels, squid and fresh vegetables",
                calories: "430 kcal",
                protein: "40g protein",
              ),

              const SizedBox(height: 25),

              // =================================================
              // NUTRITION SUMMARY
              // =================================================

              const Text(
                "Nutrition Summary",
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
                    child: _nutritionCard(
                      icon: Icons.grain,
                      title: "Protein",
                      value: "110g",
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: _nutritionCard(
                      icon: Icons.energy_savings_leaf,
                      title: "Carbs",
                      value: "145g",
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              Row(
                children: [

                  Expanded(
                    child: _nutritionCard(
                      icon: Icons.water_drop,
                      title: "Fats",
                      value: "48g",
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: _nutritionCard(
                      icon: Icons.local_fire_department,
                      title: "Calories",
                      value: "1,280",
                    ),
                  ),
                ],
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

              // HOME
              GestureDetector(
                onTap: () {
                  Navigator.popUntil(
                    context,
                        (route) => route.isFirst,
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

              // WORKOUT
              GestureDetector(
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    '/workout',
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

              // CENTER SPACE
              const SizedBox(
                width: 60,
              ),

              // MEAL
              GestureDetector(
                onTap: () {
                  // Already on Meal page
                },

                child: Column(
                  mainAxisAlignment:
                  MainAxisAlignment.center,
                  children: const [

                    Icon(
                      Icons.restaurant,
                      color: Colors.green,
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
                  // Profile action
                },

                child: Column(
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
  // CATEGORY CARD
  // =========================================================

  Widget _categoryCard({
    required IconData icon,
    required String title,
  }) {
    return Container(
      width: 110,
      height: 105,

      margin: const EdgeInsets.only(right: 12),

      decoration: BoxDecoration(
        color: const Color(0xFF2B2B2B),
        borderRadius: BorderRadius.circular(20),
      ),

      child: Column(
        mainAxisAlignment:
        MainAxisAlignment.center,

        children: [

          Icon(
            icon,
            color: Colors.lightGreen,
            size: 32,
          ),

          const SizedBox(height: 8),

          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 13,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  // =========================================================
  // MEAL CARD
  // =========================================================

  Widget _mealCard({
    required IconData icon,
    required String title,
    required String description,
    required String calories,
    required String protein,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(15),

      decoration: BoxDecoration(
        color: const Color(0xFF001500),
        borderRadius: BorderRadius.circular(20),
      ),

      child: Row(
        children: [

          // Meal Icon
          Container(
            width: 70,
            height: 70,

            decoration: BoxDecoration(
              color: Colors.green.withOpacity(0.15),
              borderRadius: BorderRadius.circular(18),
            ),

            child: Icon(
              icon,
              color: Colors.lightGreen,
              size: 34,
            ),
          ),

          const SizedBox(width: 15),

          // Meal information
          Expanded(
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,

              children: [

                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  description,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 12,
                    height: 1.3,
                  ),
                ),

                const SizedBox(height: 8),

                Row(
                  children: [

                    const Icon(
                      Icons.local_fire_department,
                      color: Colors.orange,
                      size: 16,
                    ),

                    const SizedBox(width: 4),

                    Text(
                      calories,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 12,
                      ),
                    ),

                    const SizedBox(width: 12),

                    const Icon(
                      Icons.fitness_center,
                      color: Colors.lightGreen,
                      size: 16,
                    ),

                    const SizedBox(width: 4),

                    Text(
                      protein,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(width: 5),

          const Icon(
            Icons.arrow_forward_ios,
            color: Colors.grey,
            size: 16,
          ),
        ],
      ),
    );
  }

  // =========================================================
  // NUTRITION CARD
  // =========================================================

  Widget _nutritionCard({
    required IconData icon,
    required String title,
    required String value,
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
            title,
            style: const TextStyle(
              color: Colors.grey,
              fontSize: 13,
            ),
          ),

          const SizedBox(height: 4),

          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}