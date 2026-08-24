import 'package:flutter/material.dart';
import 'app_routes.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF002300),

      // ---------------- APP BAR ----------------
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
          "FitPulse",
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

      body: Stack(
        children: [

          // ---------------- SCROLLING CONTENT ----------------

          SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16.0),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  // ---------------- SEARCH BOX ----------------

                  TextField(
                    decoration: InputDecoration(
                      hintText: "Search...",
                      hintStyle: const TextStyle(
                        color: Colors.grey,
                      ),

                      prefixIcon: const Icon(
                        Icons.search,
                        color: Colors.grey,
                      ),

                      filled: true,
                      fillColor: Colors.black38,

                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(25),
                        borderSide: const BorderSide(
                          color: Colors.green,
                          width: 2,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 25),

                  // ---------------- FOOD CATEGORIES ----------------

                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,

                    child: Row(
                      children: [

                        // VEGETARIANS
                        GestureDetector(
                          onTap: () {
                            _showCategoryMessage(
                              context,
                              "Vegetarians",
                              "Vegetarian meals are rich in vegetables, fruits, grains and plant-based foods. They can provide important vitamins, minerals and fiber.",
                            );
                          },
                          child: _foodItem(
                            'assets/images/p1.jpg',
                            'Vegitarians',
                          ),
                        ),

                        // SEAFOODS
                        GestureDetector(
                          onTap: () {
                            _showCategoryMessage(
                              context,
                              "SeaFoods",
                              "Seafood is a good source of protein and can provide important nutrients such as omega-3 fatty acids.",
                            );
                          },
                          child: _foodItem(
                            'assets/images/p2.jpg',
                            'SeaFoods',
                          ),
                        ),

                        // HIGH PROTEIN
                        GestureDetector(
                          onTap: () {
                            _showCategoryMessage(
                              context,
                              "High-Protein",
                              "High-protein meals can support muscle growth, recovery and help you feel full for longer.",
                            );
                          },
                          child: _foodItem(
                            'assets/images/p3.webp',
                            'High-Protien',
                          ),
                        ),

                        // KETO
                        GestureDetector(
                          onTap: () {
                            _showCategoryMessage(
                              context,
                              "Keto",
                              "Keto meals are generally low in carbohydrates and higher in fats and protein.",
                            );
                          },
                          child: _foodItem(
                            'assets/images/p4.webp',
                            'keto',
                          ),
                        ),

                        // LUNCH
                        GestureDetector(
                          onTap: () {
                            _showCategoryMessage(
                              context,
                              "Lunch",
                              "A balanced lunch can provide energy and nutrients to help you stay active throughout the day.",
                            );
                          },
                          child: _foodItem(
                            'assets/images/p6.jpg',
                            'Lunch',
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 25),

                  // ---------------- SEARCH RESULT ----------------

                  Row(
                    children: [
                      const Text(
                        "SEARCH RESULT",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),

                      const Spacer(),

                      const Icon(
                        Icons.filter,
                        color: Colors.white,
                      ),
                    ],
                  ),

                  const SizedBox(height: 15),

                  // =====================================================
                  // FIRST MEAL CARD
                  // =====================================================

                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),

                    decoration: BoxDecoration(
                      color: const Color(0xFF001500),
                      borderRadius: BorderRadius.circular(20),
                    ),

                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        // IMAGE
                        Stack(
                          children: [

                            ClipRRect(
                              borderRadius: BorderRadius.circular(10),

                              child: Image.asset(
                                'assets/images/Spicy.jpg',
                                width: 150,
                                height: 180,
                                fit: BoxFit.cover,
                              ),
                            ),

                            // FOLLOW BUTTON
                            Positioned(
                              top: 10,
                              right: 8,

                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 7,
                                ),

                                decoration: BoxDecoration(
                                  color: Colors.lightGreenAccent,
                                  borderRadius: BorderRadius.circular(40),
                                ),

                                child: const Text(
                                  "Follow",
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(width: 15),

                        // RIGHT SIDE
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [

                              // TITLE
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [

                                  const Expanded(
                                    child: Text(
                                      'Spicy Thai\nSeafood Medley',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),

                                  const SizedBox(width: 5),

                                  const Icon(
                                    Icons.bookmark_border,
                                    color: Colors.white,
                                    size: 28,
                                  ),
                                ],
                              ),

                              const SizedBox(height: 12),

                              // DESCRIPTION
                              const Text(
                                'A fiery mix of shrimp, mussels, squid, '
                                    'and fresh veggies sautéed in Thai chili '
                                    'garlic sauce.',
                                style: TextStyle(
                                  color: Colors.grey,
                                  fontSize: 13,
                                  height: 1.4,
                                ),
                                maxLines: 3,
                                overflow: TextOverflow.ellipsis,
                              ),

                              const SizedBox(height: 15),

                              // REACTIONS
                              Row(
                                children: [

                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 6,
                                    ),

                                    decoration: BoxDecoration(
                                      color: Colors.black,
                                      borderRadius: BorderRadius.circular(25),
                                    ),

                                    child: const Row(
                                      children: [

                                        Text(
                                          '🍤',
                                          style: TextStyle(fontSize: 20),
                                        ),

                                        SizedBox(width: 5),

                                        Text(
                                          '🌶️',
                                          style: TextStyle(fontSize: 20),
                                        ),

                                        SizedBox(width: 5),

                                        Text(
                                          '🍅',
                                          style: TextStyle(fontSize: 20),
                                        ),

                                        SizedBox(width: 5),

                                        Text(
                                          '🥬',
                                          style: TextStyle(fontSize: 20),
                                        ),
                                      ],
                                    ),
                                  ),

                                  const Spacer(),

                                  const Row(
                                    children: [

                                      Icon(
                                        Icons.chat_bubble,
                                        color: Colors.white,
                                        size: 15,
                                      ),

                                      SizedBox(width: 5),

                                      Text(
                                        '12',
                                        style: TextStyle(
                                          fontSize: 15,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  // ---------------- NUTRITION ----------------

                  const SizedBox(height: 15),

                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,

                    child: Row(
                      children: [

                        _nutritionCard(
                          icon: Icons.local_fire_department,
                          title: "calories",
                          value: "430",
                          unit: "kacl",
                        ),

                        _nutritionCard(
                          icon: Icons.grain,
                          title: "Protiens",
                          value: "40",
                          unit: "g",
                        ),

                        _nutritionCard(
                          icon: Icons.local_fire_department,
                          title: "carbs",
                          value: "12",
                          unit: "g",
                        ),

                        _nutritionCard(
                          icon: Icons.local_fire_department,
                          title: "Fats",
                          value: "27.5",
                          unit: "g",
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 15),

                  // =====================================================
                  // SECOND MEAL CARD
                  // =====================================================

                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),

                    decoration: BoxDecoration(
                      color: const Color(0xFF001500),
                      borderRadius: BorderRadius.circular(20),
                    ),

                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        // IMAGE
                        Stack(
                          children: [

                            ClipRRect(
                              borderRadius: BorderRadius.circular(10),

                              child: Image.asset(
                                'assets/images/p6.jpg',
                                width: 150,
                                height: 180,
                                fit: BoxFit.cover,
                              ),
                            ),

                            Positioned(
                              top: 10,
                              right: 8,

                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 7,
                                ),

                                decoration: BoxDecoration(
                                  color: Colors.lightGreenAccent,
                                  borderRadius: BorderRadius.circular(40),
                                ),

                                child: const Text(
                                  "Follow",
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(width: 15),

                        // RIGHT SIDE
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [

                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [

                                  const Expanded(
                                    child: Text(
                                      'Thai Heat,\n Ocean Fresh',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),

                                  const SizedBox(width: 5),

                                  const Icon(
                                    Icons.bookmark_border,
                                    color: Colors.white,
                                    size: 28,
                                  ),
                                ],
                              ),

                              const SizedBox(height: 12),

                              const Text(
                                'A fiery mix of shrimp, mussels, squid, '
                                    'and fresh veggies sautéed in Thai chili '
                                    'garlic sauce.',
                                style: TextStyle(
                                  color: Colors.grey,
                                  fontSize: 13,
                                  height: 1.4,
                                ),
                                maxLines: 3,
                                overflow: TextOverflow.ellipsis,
                              ),

                              const SizedBox(height: 15),

                              Row(
                                children: [

                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 6,
                                    ),

                                    decoration: BoxDecoration(
                                      color: Colors.black,
                                      borderRadius: BorderRadius.circular(25),
                                    ),

                                    child: const Row(
                                      children: [

                                        Text(
                                          '🍤',
                                          style: TextStyle(fontSize: 20),
                                        ),

                                        SizedBox(width: 5),

                                        Text(
                                          '🌶️',
                                          style: TextStyle(fontSize: 20),
                                        ),

                                        SizedBox(width: 5),

                                        Text(
                                          '🍅',
                                          style: TextStyle(fontSize: 20),
                                        ),

                                        SizedBox(width: 5),

                                        Text(
                                          '🥬',
                                          style: TextStyle(fontSize: 20),
                                        ),
                                      ],
                                    ),
                                  ),

                                  const Spacer(),

                                  const Row(
                                    children: [

                                      Icon(
                                        Icons.chat_bubble,
                                        color: Colors.white,
                                        size: 15,
                                      ),

                                      SizedBox(width: 5),

                                      Text(
                                        '12',
                                        style: TextStyle(
                                          fontSize: 15,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),

         //contact btn


          Positioned(
            right: 20,
            bottom: 20,

            child: FloatingActionButton.extended(
              heroTag: "contactUsButton",

              backgroundColor: Colors.green,

              elevation: 6,

              onPressed: () {
                Navigator.pushNamed(
                  context,
                  AppRoutes.contact_form,
                );
              },

              icon: const Icon(
                Icons.contact_mail,
                color: Colors.white,
              ),

              label: const Text(
                '',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          Positioned(
            right: 60,
            bottom: 60,

            child: FloatingActionButton.extended(
              heroTag: "Profile Data",

              backgroundColor: Colors.green,

              elevation: 6,

              onPressed: () {
                Navigator.pushNamed(
                  context,
                  AppRoutes.profile_view,
                );
              },

              icon: const Icon(
                Icons.person,
                color: Colors.white,
              ),

              label: const Text(
                '',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),

      // =====================================================
      // YOUR EXISTING BOTTOM APP BAR
      // =====================================================

      bottomNavigationBar: BottomAppBar(
        color: const Color(0xFF373737),
        shape: const CircularNotchedRectangle(),
        notchMargin: 8,

        child: SizedBox(
          height: 70,

          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,

            children: [

              // HOME
              GestureDetector(
                onTap: () {
                  // Home action
                },

                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,

                  children: const [

                    Icon(
                      Icons.home,
                      color: Colors.green,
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

                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,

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

              // EMPTY SPACE FOR GRAPH BUTTON
              const SizedBox(width: 60),

              // MEAL
              GestureDetector(
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    AppRoutes.meal,
                  );
                },

                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,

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

                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,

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
      // EXISTING GRAPH BUTTON
      // =====================================================

      floatingActionButton: FloatingActionButton(
        heroTag: "graphButton",

        onPressed: () {
          Navigator.pushNamed(
            context,
            AppRoutes.graph,
          );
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

  // =====================================================
  // CATEGORY MESSAGE
  // =====================================================

  void _showCategoryMessage(
      BuildContext context,
      String title,
      String message,
      ) {
    showDialog(
      context: context,

      builder: (context) {
        return AlertDialog(
          backgroundColor: const Color(0xFF001500),

          title: Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),

          content: Text(
            message,
            style: const TextStyle(
              color: Colors.grey,
              fontSize: 15,
              height: 1.4,
            ),
          ),

          actions: [

            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },

              child: const Text(
                "OK",
                style: TextStyle(
                  color: Colors.green,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  // =====================================================
  // NUTRITION CARD
  // =====================================================

  Widget _nutritionCard({
    required IconData icon,
    required String title,
    required String value,
    required String unit,
  }) {
    return Container(
      width: 120,
      height: 160,

      margin: const EdgeInsets.only(right: 12),

      decoration: BoxDecoration(
        color: const Color(0xFF2B2B2B),
        borderRadius: BorderRadius.circular(30),
      ),

      padding: const EdgeInsets.all(10),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [

          Container(
            width: 55,
            height: 55,

            decoration: BoxDecoration(
              color: const Color(0xFF2B2B2B),
              borderRadius: BorderRadius.circular(18),
            ),

            child: Icon(
              icon,
              color: Colors.orange,
              size: 28,
            ),
          ),

          const SizedBox(height: 10),

          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w500,
            ),
          ),

          const SizedBox(height: 12),

          Row(
            crossAxisAlignment: CrossAxisAlignment.end,

            children: [

              Text(
                value,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(width: 4),

              Padding(
                padding: const EdgeInsets.only(bottom: 4),

                child: Text(
                  unit,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // =====================================================
  // FOOD ITEM
  // =====================================================

  Widget _foodItem(
      String imagePath,
      String name,
      ) {
    return Container(
      margin: const EdgeInsets.only(right: 18),

      child: Column(
        children: [

          ClipOval(
            child: Image.asset(
              imagePath,
              width: 75,
              height: 75,
              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(height: 8),

          Text(
            name,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}