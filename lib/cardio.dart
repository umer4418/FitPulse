import 'package:flutter/material.dart';
import 'app_routes.dart';
import 'home.dart';

class CardioPage extends StatelessWidget {
  const CardioPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:const Color(0xFFF6F7F9),

      appBar: AppBar(
        backgroundColor: const Color(0xFFF6F7F9),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: Colors.black,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Text(
          "Cardio",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // ---------------- CARDIO BANNER ----------------
            Container(
              height: 190,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.green,
                borderRadius: BorderRadius.circular(25),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  children: [

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          Text(
                            "CARDIO",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          SizedBox(height: 8),

                          Text(
                            "Boost your heart health\nand burn calories.",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 15,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const Icon(
                      Icons.directions_run,
                      color: Colors.white,
                      size: 80,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 25),

            // ---------------- STATS ----------------
            Row(
              children: [
                _statCard(
                  Icons.local_fire_department,
                  "320",
                  "Calories",
                ),

                const SizedBox(width: 12),

                _statCard(
                  Icons.timer,
                  "30",
                  "Minutes",
                ),

                const SizedBox(width: 12),

                _statCard(
                  Icons.speed,
                  "Medium",
                  "Level",
                ),
              ],
            ),

            const SizedBox(height: 30),

            const Text(
              "Cardio Workouts",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            _workoutCard(
              Icons.directions_run,
              "Running",
              "30 min • 300 Calories",
            ),

            _workoutCard(
              Icons.pedal_bike,
              "Cycling",
              "40 min • 350 Calories",
            ),

            _workoutCard(
              Icons.accessibility_new,
              "Jump Rope",
              "20 min • 250 Calories",
            ),

            _workoutCard(
              Icons.flash_on,
              "HIIT",
              "25 min • 320 Calories",
            ),

            _workoutCard(
              Icons.stairs,
              "Stair Climbing",
              "20 min • 220 Calories",
            ),
          ],
        ),
      ),
    );
  }

  // ---------------- STAT CARD ----------------
  static Widget _statCard(
      IconData icon,
      String value,
      String title,
      ) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(
          vertical: 15,
          horizontal: 5,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              color: Colors.green,
              size: 25,
            ),

            const SizedBox(height: 7),

            Text(
              value,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),

            const SizedBox(height: 3),

            Text(
              title,
              style: const TextStyle(
                color: Colors.grey,
                fontSize: 11,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ---------------- WORKOUT CARD ----------------
  static Widget _workoutCard(
      IconData icon,
      String title,
      String subtitle,
      ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [

          Container(
            height: 55,
            width: 55,
            decoration: BoxDecoration(
              color: Colors.green.withOpacity(0.15),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Icon(
              icon,
              color: Colors.green,
              size: 30,
            ),
          ),

          const SizedBox(width: 15),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  subtitle,
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),

          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            child: const Text("Start"),
          ),
        ],
      ),
    );
  }
}