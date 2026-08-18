import 'package:flutter/material.dart';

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

        // Back button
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
          "Search for Meal",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),

        centerTitle: true,

        // Three dot menu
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

      // ---------------- BODY ----------------
      body: SingleChildScrollView(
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

              // ---------------- CATEGORY IMAGES ----------------
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _foodItem(
                      'assets/images/p1.jpg',
                      'Vegitarians',
                    ),

                    _foodItem(
                      'assets/images/p2.jpg',
                      'SeaFoods',
                    ),

                    _foodItem(
                      'assets/images/p3.webp',
                      'High-Protien',
                    ),

                    _foodItem(
                      'assets/images/p4.webp',
                      'keto',
                    ),

                    _foodItem(
                      'assets/images/p6.jpg',
                      'Lunch',
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              // ---------------- SEARCH RESULT ----------------
              const Text(
                "SEARCH RESULT",
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),

              const SizedBox(height: 15),

              // ---------------- MEAL CARD ----------------
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFF071107),
                  borderRadius: BorderRadius.circular(20),
                ),

                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    // ---------------- IMAGE + FOLLOW BUTTON ----------------
                    Stack(
                      children: [

                        ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.asset(
                            'assets/images/spicy.jpg',
                            width: 150,
                            height: 150,
                            fit: BoxFit.cover,
                          ),
                        ),

                        // Follow button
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
                              borderRadius: BorderRadius.circular(20),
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

                    // ---------------- RIGHT SIDE ----------------
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

                          // TITLE + BOOKMARK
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

                          // ---------------- REACTIONS + COMMENTS ----------------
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
                                      style: TextStyle(
                                        fontSize: 20,
                                      ),
                                    ),

                                    SizedBox(width: 5),

                                    Text(
                                      '🌶️',
                                      style: TextStyle(
                                        fontSize: 20,
                                      ),
                                    ),

                                    SizedBox(width: 5),

                                    Text(
                                      '🍅',
                                      style: TextStyle(
                                        fontSize: 20,
                                      ),
                                    ),

                                    SizedBox(width: 5),

                                    Text(
                                      '🥬',
                                      style: TextStyle(
                                        fontSize: 20,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              const Spacer(),

                              const Icon(
                                Icons.chat_bubble,
                                color: Colors.white,
                                size: 15,
                              ),

                              const SizedBox(width: 5),

                              const Text(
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
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),

      // ---------------- BOTTOM NAVIGATION BAR ----------------
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,

        selectedItemColor: Colors.blue,

        unselectedItemColor: Colors.black,

        type: BottomNavigationBarType.fixed,

        onTap: (index) {

          if (index == 0) {
            return;
          }

          if (index == 1) {
            Navigator.pushNamed(
              context,
              '/home',
            );
          }

          if (index == 2) {
            Navigator.pushNamed(
              context,
              '/home',
            );
          }

          if (index == 3) {
            // Profile action
          }
        },

        items: const [

          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.fitness_center),
            label: "Workout",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.restaurant),
            label: "Meal",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Profile",
          ),
        ],
      ),
    );
  }

  // ---------------- FOOD ITEM FUNCTION ----------------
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