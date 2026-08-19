import 'package:flutter/material.dart';
import 'app_routes.dart';

class YogaPage extends StatelessWidget {
  const YogaPage({super.key});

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
          "Yoga",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),

        centerTitle: true,
      ),

      // ---------------- BODY ----------------
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // ---------------- YOGA BANNER ----------------
            Container(
              height: 190,
              width: double.infinity,

              decoration: BoxDecoration(
                color: const Color(0xFF001500),
                borderRadius: BorderRadius.circular(25),
                border: Border.all(
                  color: Colors.green,
                  width: 1,
                ),
              ),

              child: Padding(
                padding: const EdgeInsets.all(20),

                child: Row(
                  children: [

                    Expanded(
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.start,

                        mainAxisAlignment:
                        MainAxisAlignment.center,

                        children: const [

                          Text(
                            "YOGA",
                            style: TextStyle(
                              color: Colors.lightGreenAccent,
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          SizedBox(height: 8),

                          Text(
                            "Improve flexibility,\n"
                                "balance and relaxation.",
                            style: TextStyle(
                              color: Colors.grey,
                              fontSize: 15,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const Icon(
                      Icons.self_improvement,
                      color: Colors.lightGreenAccent,
                      size: 80,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 25),

            // ---------------- BENEFITS ----------------
            const Text(
              "Yoga Benefits",
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            Row(
              children: [

                _benefitCard(
                  Icons.accessibility_new,
                  "Flexibility",
                ),

                const SizedBox(width: 10),

                _benefitCard(
                  Icons.balance,
                  "Balance",
                ),

                const SizedBox(width: 10),

                _benefitCard(
                  Icons.spa,
                  "Relaxation",
                ),
              ],
            ),

            const SizedBox(height: 30),

            // ---------------- SESSIONS TITLE ----------------
            const Text(
              "Yoga Sessions",
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            // ---------------- YOGA SESSIONS ----------------

            _yogaCard(
              Icons.wb_sunny,
              "Morning Yoga",
              "15 min • Beginner",
            ),

            _yogaCard(
              Icons.self_improvement,
              "Beginner Yoga",
              "20 min • Easy",
            ),

            _yogaCard(
              Icons.fitness_center,
              "Power Yoga",
              "30 min • Advanced",
            ),

            _yogaCard(
              Icons.spa,
              "Relaxation Yoga",
              "20 min • Easy",
            ),

            _yogaCard(
              Icons.accessibility_new,
              "Full Body Stretch",
              "25 min • Medium",
            ),
          ],
        ),
      ),
    );
  }

  // =========================================================
  // BENEFIT CARD
  // =========================================================

  static Widget _benefitCard(
      IconData icon,
      String title,
      ) {
    return Expanded(
      child: Container(
        height: 105,

        decoration: BoxDecoration(
          color: const Color(0xFF2B2B2B),
          borderRadius: BorderRadius.circular(18),
        ),

        child: Column(
          mainAxisAlignment:
          MainAxisAlignment.center,

          children: [

            Icon(
              icon,
              color: Colors.lightGreenAccent,
              size: 30,
            ),

            const SizedBox(height: 8),

            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // =========================================================
  // YOGA CARD
  // =========================================================

  static Widget _yogaCard(
      IconData icon,
      String title,
      String subtitle,
      ) {
    return Container(
      margin: const EdgeInsets.only(
        bottom: 12,
      ),

      padding: const EdgeInsets.all(15),

      decoration: BoxDecoration(
        color: const Color(0xFF001500),
        borderRadius: BorderRadius.circular(18),

        border: Border.all(
          color: Colors.green.withOpacity(0.3),
          width: 1,
        ),
      ),

      child: Row(
        children: [

          // ---------------- ICON ----------------

          Container(
            height: 55,
            width: 55,

            decoration: BoxDecoration(
              color: const Color(0xFF2B2B2B),
              borderRadius: BorderRadius.circular(15),
            ),

            child: Icon(
              icon,
              color: Colors.lightGreenAccent,
              size: 30,
            ),
          ),

          const SizedBox(width: 15),

          // ---------------- TEXT ----------------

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
                  subtitle,
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),

          // ---------------- START BUTTON ----------------

          ElevatedButton(
            onPressed: () {},

            style: ElevatedButton.styleFrom(
              backgroundColor:
              Colors.lightGreenAccent,

              foregroundColor: Colors.black,

              elevation: 0,

              shape: RoundedRectangleBorder(
                borderRadius:
                BorderRadius.circular(20),
              ),
            ),

            child: const Text(
              "Start",
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}