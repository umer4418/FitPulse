import 'package:flutter/material.dart';
import 'home.dart';
import 'app_routes.dart';

class GraphPage extends StatelessWidget {
  const GraphPage({super.key});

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
          "Progress",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),

        centerTitle: true,

        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.more_vert,
              color: Colors.white,
            ),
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
              // WEEKLY PROGRESS TITLE
              // =================================================

              const Text(
                "WEEKLY PROGRESS",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1,
                ),
              ),

              const SizedBox(height: 15),

              // =================================================
              // GRAPH CARD
              // =================================================

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),

                decoration: BoxDecoration(
                  color: const Color(0xFF001500),
                  borderRadius: BorderRadius.circular(25),
                ),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    // GRAPH TITLE
                    const Text(
                      "Calories Burned",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 5),

                    const Text(
                      "Your calories burned this week",
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 13,
                      ),
                    ),

                    const SizedBox(height: 20),

                    // GRAPH
                    SizedBox(
                      height: 250,
                      width: double.infinity,

                      child: CustomPaint(
                        painter: WeeklyGraphPainter(),
                      ),
                    ),

                    const SizedBox(height: 10),

                    // DAYS
                    Row(
                      mainAxisAlignment:
                      MainAxisAlignment.spaceAround,

                      children: const [

                        Text(
                          "M",
                          style: TextStyle(
                            color: Colors.grey,
                          ),
                        ),

                        Text(
                          "T",
                          style: TextStyle(
                            color: Colors.grey,
                          ),
                        ),

                        Text(
                          "W",
                          style: TextStyle(
                            color: Colors.grey,
                          ),
                        ),

                        Text(
                          "T",
                          style: TextStyle(
                            color: Colors.grey,
                          ),
                        ),

                        Text(
                          "F",
                          style: TextStyle(
                            color: Colors.grey,
                          ),
                        ),

                        Text(
                          "S",
                          style: TextStyle(
                            color: Colors.grey,
                          ),
                        ),

                        Text(
                          "S",
                          style: TextStyle(
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              // =================================================
              // STATISTICS
              // =================================================

              const Text(
                "YOUR STATISTICS",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1,
                ),
              ),

              const SizedBox(height: 15),

              // FIRST ROW
              Row(
                children: [

                  Expanded(
                    child: _statCard(
                      icon: Icons.local_fire_department,
                      title: "Calories",
                      value: "2,450",
                      unit: "kcal",
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: _statCard(
                      icon: Icons.directions_walk,
                      title: "Steps",
                      value: "42,300",
                      unit: "steps",
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // SECOND ROW
              Row(
                children: [

                  Expanded(
                    child: _statCard(
                      icon: Icons.timer,
                      title: "Workout",
                      value: "3h 25m",
                      unit: "time",
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: _statCard(
                      icon: Icons.fitness_center,
                      title: "Sessions",
                      value: "8",
                      unit: "workouts",
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 25),

              // =================================================
              // WEEKLY GOAL
              // =================================================

              const Text(
                "THIS WEEK",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1,
                ),
              ),

              const SizedBox(height: 15),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),

                decoration: BoxDecoration(
                  color: const Color(0xFF001500),
                  borderRadius: BorderRadius.circular(25),
                ),

                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,

                  children: [

                    // TITLE + PERCENTAGE
                    Row(
                      children: [

                        const Expanded(
                          child: Text(
                            "Workout Goal",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),

                        const Text(
                          "75%",
                          style: TextStyle(
                            color: Colors.lightGreenAccent,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 15),

                    // PROGRESS BAR
                    ClipRRect(
                      borderRadius:
                      BorderRadius.circular(20),

                      child: LinearProgressIndicator(
                        value: 0.75,
                        minHeight: 12,

                        backgroundColor:
                        Colors.grey.shade800,

                        valueColor:
                        const AlwaysStoppedAnimation<
                            Color>(
                          Colors.lightGreenAccent,
                        ),
                      ),
                    ),

                    const SizedBox(height: 12),

                    const Text(
                      "6 of 8 workouts completed",
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              // =================================================
              // QUICK SUMMARY
              // =================================================

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),

                decoration: BoxDecoration(
                  color: const Color(0xFF2B2B2B),
                  borderRadius: BorderRadius.circular(25),
                ),

                child: Row(
                  children: [

                    Container(
                      width: 55,
                      height: 55,

                      decoration: BoxDecoration(
                        color: Colors.lightGreenAccent
                            .withOpacity(0.15),

                        borderRadius:
                        BorderRadius.circular(18),
                      ),

                      child: const Icon(
                        Icons.trending_up,
                        color: Colors.lightGreenAccent,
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
                            "Great progress!",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          SizedBox(height: 5),

                          Text(
                            "You are doing better than last week.",
                            style: TextStyle(
                              color: Colors.grey,
                              fontSize: 13,
                            ),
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

      // =====================================================
      // BOTTOM NAVIGATION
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

                  // Direct navigation to Home
                  Navigator.pushReplacement(
                    context,

                    MaterialPageRoute(
                      builder: (context) =>
                      const Home(),
                    ),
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

                  Navigator.pushReplacementNamed(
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

              // =================================================
              // EMPTY SPACE
              // =================================================

              const SizedBox(
                width: 60,
              ),

              // =================================================
              // MEAL
              // =================================================

              GestureDetector(
                onTap: () {

                  Navigator.pushReplacementNamed(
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

                  Navigator.pushReplacementNamed(
                    context,
                    AppRoutes.profile,
                  );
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
      // FLOATING ACTION BUTTON
      // =====================================================

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Already on graph/progress page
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

  static Widget _statCard({
    required IconData icon,
    required String title,
    required String value,
    required String unit,
  }) {
    return Container(
      height: 150,

      padding: const EdgeInsets.all(15),

      decoration: BoxDecoration(
        color: const Color(0xFF2B2B2B),
        borderRadius: BorderRadius.circular(25),
      ),

      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,

        children: [

          Container(
            width: 50,
            height: 50,

            decoration: BoxDecoration(
              color: const Color(0xFF373737),
              borderRadius:
              BorderRadius.circular(16),
            ),

            child: Icon(
              icon,
              color: Colors.lightGreenAccent,
              size: 27,
            ),
          ),

          const SizedBox(height: 12),

          Text(
            title,
            style: const TextStyle(
              color: Colors.grey,
              fontSize: 13,
            ),
          ),

          const SizedBox(height: 4),

          Row(
            crossAxisAlignment:
            CrossAxisAlignment.end,

            children: [

              Text(
                value,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(width: 4),

              Padding(
                padding:
                const EdgeInsets.only(bottom: 2),

                child: Text(
                  unit,
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 11,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// =============================================================
// CUSTOM WEEKLY GRAPH
// =============================================================

class WeeklyGraphPainter extends CustomPainter {

  @override
  void paint(
      Canvas canvas,
      Size size,
      ) {

    // ---------------------------------------------------------
    // PAINT OBJECTS
    // ---------------------------------------------------------

    final gridPaint = Paint()
      ..color = Colors.grey.withOpacity(0.18)
      ..strokeWidth = 1;

    final linePaint = Paint()
      ..color = Colors.lightGreenAccent
      ..strokeWidth = 4
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final dotPaint = Paint()
      ..color = Colors.lightGreenAccent
      ..style = PaintingStyle.fill;

    // ---------------------------------------------------------
    // GRAPH AREA
    // ---------------------------------------------------------

    const double leftPadding = 45;
    const double rightPadding = 10;
    const double topPadding = 15;
    const double bottomPadding = 15;

    final graphWidth =
        size.width -
            leftPadding -
            rightPadding;

    final graphHeight =
        size.height -
            topPadding -
            bottomPadding;

    // ---------------------------------------------------------
    // HORIZONTAL GRID LINES
    // ---------------------------------------------------------

    for (int i = 0; i <= 4; i++) {

      final y =
          topPadding +
              (graphHeight / 4) * i;

      canvas.drawLine(
        Offset(
          leftPadding,
          y,
        ),

        Offset(
          size.width - rightPadding,
          y,
        ),

        gridPaint,
      );
    }

    // ---------------------------------------------------------
    // Y AXIS LABELS
    // ---------------------------------------------------------

    const labels = [
      "600",
      "450",
      "300",
      "150",
      "0",
    ];

    for (int i = 0; i < labels.length; i++) {

      final y =
          topPadding +
              (graphHeight / 4) * i;

      final textPainter = TextPainter(
        text: TextSpan(
          text: labels[i],
          style: const TextStyle(
            color: Colors.grey,
            fontSize: 10,
          ),
        ),

        textDirection: TextDirection.ltr,
      );

      textPainter.layout();

      textPainter.paint(
        canvas,

        Offset(
          0,
          y - 6,
        ),
      );
    }

    // ---------------------------------------------------------
    // DATA
    // ---------------------------------------------------------

    final values = [
      320.0,
      450.0,
      280.0,
      500.0,
      390.0,
      600.0,
      420.0,
    ];

    // ---------------------------------------------------------
    // CREATE GRAPH PATH
    // ---------------------------------------------------------

    final path = Path();

    final points = <Offset>[];

    for (int i = 0; i < values.length; i++) {

      final x =
          leftPadding +
              (graphWidth / 6) * i;

      final normalizedValue =
          values[i] / 600;

      final y =
          topPadding +
              graphHeight -
              (normalizedValue * graphHeight);

      final point = Offset(
        x,
        y,
      );

      points.add(point);

      if (i == 0) {
        path.moveTo(
          point.dx,
          point.dy,
        );
      } else {
        path.lineTo(
          point.dx,
          point.dy,
        );
      }
    }

    // ---------------------------------------------------------
    // DRAW LINE
    // ---------------------------------------------------------

    canvas.drawPath(
      path,
      linePaint,
    );

    // ---------------------------------------------------------
    // DRAW DOTS
    // ---------------------------------------------------------

    for (final point in points) {

      canvas.drawCircle(
        point,
        6,
        dotPaint,
      );

      canvas.drawCircle(
        point,
        3,
        Paint()
          ..color = const Color(0xFF002300)
          ..style = PaintingStyle.fill,
      );
    }
  }

  @override
  bool shouldRepaint(
      covariant CustomPainter oldDelegate,
      ) {
    return false;
  }
}