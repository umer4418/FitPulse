import 'package:flutter/material.dart';
import 'controllers/cardio_controller.dart';

class CardioPage extends StatefulWidget {
  const CardioPage({super.key});

  @override
  State<CardioPage> createState() => _CardioPageState();
}

class _CardioPageState extends State<CardioPage> {
  // ---------------- CONTROLLER ----------------
  final CardioController controller = CardioController();

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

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
          "Cardio",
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

            // =====================================================
            // CARDIO BANNER
            // =====================================================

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
                            "CARDIO",
                            style: TextStyle(
                              color: Colors.lightGreenAccent,
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          SizedBox(height: 8),

                          Text(
                            "Boost your heart health\n"
                                "and burn calories.",
                            style: TextStyle(
                              color: Colors.grey,
                              fontSize: 15,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const Icon(
                      Icons.directions_run,
                      color: Colors.lightGreenAccent,
                      size: 80,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 25),

            // =====================================================
            // TIMER CARD
            // =====================================================

            Container(
              width: double.infinity,

              padding: const EdgeInsets.all(20),

              decoration: BoxDecoration(
                color: const Color(0xFF001500),
                borderRadius: BorderRadius.circular(25),
                border: Border.all(
                  color: Colors.green.withOpacity(0.4),
                  width: 1,
                ),
              ),

              child: Column(
                children: [

                  const Text(
                    "WORKOUT TIME",
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  // TIMER
                  Text(
                    controller.formattedTime,
                    style: const TextStyle(
                      color: Colors.lightGreenAccent,
                      fontSize: 48,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 20),

                  // ---------------- BUTTONS ----------------
                  Row(
                    mainAxisAlignment:
                    MainAxisAlignment.center,

                    children: [

                      // START
                      ElevatedButton(
                        onPressed: controller.isRunning
                            ? null
                            : () {
                          controller.startTimer(() {
                            setState(() {});
                          });
                        },

                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                          Colors.lightGreenAccent,
                          foregroundColor: Colors.black,

                          shape:
                          RoundedRectangleBorder(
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

                      const SizedBox(width: 8),

                      // STOP
                      ElevatedButton(
                        onPressed: controller.isRunning
                            ? () {
                          controller.stopTimer(() {
                            setState(() {});
                          });
                        }
                            : null,

                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                          Colors.orange,
                          foregroundColor:
                          Colors.white,

                          shape:
                          RoundedRectangleBorder(
                            borderRadius:
                            BorderRadius.circular(20),
                          ),
                        ),

                        child: const Text(
                          "Stop",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),

                      const SizedBox(width: 8),

                      // RESUME
                      ElevatedButton(
                        onPressed:
                        !controller.isRunning &&
                            controller.seconds > 0
                            ? () {
                          controller.resumeTimer(
                                () {
                              setState(() {});
                            },
                          );
                        }
                            : null,

                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                          Colors.green,
                          foregroundColor:
                          Colors.white,

                          shape:
                          RoundedRectangleBorder(
                            borderRadius:
                            BorderRadius.circular(20),
                          ),
                        ),

                        child: const Text(
                          "Resume",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 10),

                  // RESET
                  TextButton(
                    onPressed: () {
                      controller.resetTimer(() {
                        setState(() {});
                      });
                    },

                    child: const Text(
                      "Reset Timer",
                      style: TextStyle(
                        color: Colors.grey,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // =====================================================
            // STATS
            // =====================================================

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

            // =====================================================
            // WORKOUT TITLE
            // =====================================================

            const Text(
              "Cardio Workouts",
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            // =====================================================
            // WORKOUT CARDS
            // =====================================================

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

  // =========================================================
  // STAT CARD
  // =========================================================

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
          color: const Color(0xFF2B2B2B),
          borderRadius: BorderRadius.circular(15),
        ),

        child: Column(
          children: [

            Icon(
              icon,
              color: Colors.lightGreenAccent,
              size: 25,
            ),

            const SizedBox(height: 7),

            Text(
              value,
              style: const TextStyle(
                color: Colors.white,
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

  // =========================================================
  // WORKOUT CARD
  // =========================================================

  static Widget _workoutCard(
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

          // ICON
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

          // TEXT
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

          // START BUTTON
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