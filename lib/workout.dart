import 'dart:async';
import 'package:flutter/material.dart';
import 'app_routes.dart';

class Workout extends StatelessWidget {
  const Workout({super.key});

  // ==========================================================
  // SHOW TIMER POPUP
  // ==========================================================

  void _showTimerDialog(
      BuildContext context,
      String workoutName,
      String duration,
      ) {
    // Convert "35 min" into seconds
    final int minutes =
        int.tryParse(duration.replaceAll(RegExp(r'[^0-9]'), '')) ?? 1;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return WorkoutTimerDialog(
          workoutName: workoutName,
          initialSeconds: minutes * 60,
        );
      },
    );
  }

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
          "Workout",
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
              } else if (value == 'help') {
                // Help
              }
            },

            itemBuilder: (context) => const [
              PopupMenuItem(
                value: 'settings',
                child: Text("Settings"),
              ),
              PopupMenuItem(
                value: 'help',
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
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [

              // ====================================================
              // HEADER
              // ====================================================

              const Text(
                "Let's Get Moving!",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 6),

              const Text(
                "Choose a workout and reach your fitness goals.",
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 14,
                ),
              ),

              const SizedBox(height: 20),

              // ====================================================
              // WEEKLY GOALS
              // ====================================================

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

                      children: const [

                        Text(
                          "Weekly Goals",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        Icon(
                          Icons.emoji_events,
                          color: Colors.amber,
                          size: 32,
                        ),
                      ],
                    ),

                    const SizedBox(height: 12),

                    const Text(
                      "You've completed 80% of your weekly goal.",
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                      ),
                    ),

                    const SizedBox(height: 18),

                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),

                      child: const LinearProgressIndicator(
                        value: 0.8,
                        minHeight: 9,
                        backgroundColor: Colors.white24,

                        valueColor:
                        AlwaysStoppedAnimation<Color>(
                          Colors.lightGreenAccent,
                        ),
                      ),
                    ),

                    const SizedBox(height: 10),

                    Row(
                      mainAxisAlignment:
                      MainAxisAlignment.spaceBetween,

                      children: const [

                        Text(
                          "4 / 5 Workouts",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        Text(
                          "80%",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              // ====================================================
              // TODAY'S WORKOUT
              // ====================================================

              const Text(
                "Today's Workout",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),

              // FULL BODY
              _workoutCard(
                icon: Icons.fitness_center,
                title: "Full Body Strength",
                description:
                "Build strength and improve your endurance.",
                duration: "35 min",
                calories: "320 kcal",

                onStart: () {
                  _showTimerDialog(
                    context,
                    "Full Body Strength",
                    "35 min",
                  );
                },
              ),

              const SizedBox(height: 15),

              // CARDIO
              _workoutCard(
                icon: Icons.directions_run,
                title: "Cardio Blast",
                description:
                "Burn calories with a high intensity workout.",
                duration: "25 min",
                calories: "280 kcal",

                onStart: () {
                  _showTimerDialog(
                    context,
                    "Cardio Blast",
                    "25 min",
                  );
                },
              ),

              const SizedBox(height: 25),

              // ====================================================
              // QUICK WORKOUT
              // ====================================================

              const Text(
                "Quick Workout",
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
                    child: _quickWorkout(
                      icon: Icons.flash_on,
                      title: "HIIT",
                      time: "15 min",
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: _quickWorkout(
                      icon: Icons.accessibility_new,
                      title: "Stretch",
                      time: "10 min",
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              Row(
                children: [

                  Expanded(
                    child: _quickWorkout(
                      icon: Icons.self_improvement,
                      title: "Yoga",
                      time: "20 min",
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: _quickWorkout(
                      icon: Icons.directions_walk,
                      title: "Walking",
                      time: "30 min",
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 25),

              // ====================================================
              // WORKOUT CATEGORIES
              // ====================================================

              const Text(
                "Workout Categories",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),

              // ====================================================
              // STRENGTH TRAINING
              // ====================================================

              _categoryTile(
                icon: Icons.fitness_center,
                title: "Strength Training",
                subtitle: "Build muscle and strength",

                onTap: () {
                  Navigator.pushNamed(
                    context,
                    AppRoutes.strengthTraining,
                  );
                },
              ),

              const SizedBox(height: 12),

              // ====================================================
              // CARDIO
              // ====================================================

              _categoryTile(
                icon: Icons.directions_run,
                title: "Cardio",
                subtitle: "Improve heart health",

                onTap: () {
                  Navigator.pushNamed(
                    context,
                    AppRoutes.cardio,
                  );
                },
              ),

              const SizedBox(height: 12),

              // ====================================================
              // YOGA
              // ====================================================

              _categoryTile(
                icon: Icons.self_improvement,
                title: "Yoga & Flexibility",
                subtitle: "Relax and improve flexibility",

                onTap: () {
                  Navigator.pushNamed(
                    context,
                    AppRoutes.yoga,
                  );
                },
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),

      // ==========================================================
      // BOTTOM APP BAR
      // ==========================================================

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
                  Navigator.pop(context);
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
                  // Already on Workout
                },

                child: Column(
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

              // PROFILE

              GestureDetector(
                onTap: () {
                  Navigator.pushNamed(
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

      // ==========================================================
      // CENTER CHART BUTTON
      // ==========================================================

      floatingActionButton:
      FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(
            context,
            AppRoutes.graph,
          );
        },

        backgroundColor:
        Colors.lightGreen,

        elevation: 5,

        shape:
        RoundedRectangleBorder(
          borderRadius:
          BorderRadius.circular(30),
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

  // ============================================================
  // WORKOUT CARD
  // ============================================================

  Widget _workoutCard({
    required IconData icon,
    required String title,
    required String description,
    required String duration,
    required String calories,
    required VoidCallback onStart,
  }) {

    return Container(
      width: double.infinity,

      padding: const EdgeInsets.all(15),

      decoration: BoxDecoration(
        color: const Color(0xFF001500),
        borderRadius:
        BorderRadius.circular(20),
      ),

      child: Column(
        children: [

          Row(
            children: [

              Container(
                width: 65,
                height: 65,

                decoration: BoxDecoration(
                  color:
                  Colors.green.withOpacity(0.15),

                  borderRadius:
                  BorderRadius.circular(18),
                ),

                child: Icon(
                  icon,
                  color: Colors.lightGreen,
                  size: 32,
                ),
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
                        color: Colors.white,
                        fontSize: 17,
                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 6),

                    Text(
                      description,
                      style: const TextStyle(
                        color: Colors.grey,
                        fontSize: 12,
                        height: 1.3,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 15),

          Row(
            children: [

              const Icon(
                Icons.access_time,
                color: Colors.grey,
                size: 18,
              ),

              const SizedBox(width: 5),

              Text(
                duration,
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 13,
                ),
              ),

              const SizedBox(width: 20),

              const Icon(
                Icons.local_fire_department,
                color: Colors.orange,
                size: 18,
              ),

              const SizedBox(width: 5),

              Text(
                calories,
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 13,
                ),
              ),

              const Spacer(),

              // ==================================================
              // START BUTTON
              // ==================================================

              ElevatedButton(
                onPressed: onStart,

                style:
                ElevatedButton.styleFrom(
                  backgroundColor:
                  Colors.green,

                  foregroundColor:
                  Colors.white,

                  padding:
                  const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 8,
                  ),

                  shape:
                  RoundedRectangleBorder(
                    borderRadius:
                    BorderRadius.circular(20),
                  ),
                ),

                child:
                const Text("Start"),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ============================================================
  // QUICK WORKOUT
  // ============================================================

  Widget _quickWorkout({
    required IconData icon,
    required String title,
    required String time,
  }) {

    return Container(
      height: 115,

      decoration: BoxDecoration(
        color: const Color(0xFF2B2B2B),
        borderRadius:
        BorderRadius.circular(20),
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
              fontSize: 15,
              fontWeight:
              FontWeight.bold,
            ),
          ),

          const SizedBox(height: 4),

          Text(
            time,
            style: const TextStyle(
              color: Colors.grey,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // CATEGORY TILE
  // ============================================================

  Widget _categoryTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {

    return GestureDetector(
      onTap: onTap,

      child: Container(
        width: double.infinity,

        padding:
        const EdgeInsets.all(15),

        decoration: BoxDecoration(
          color: const Color(0xFF2B2B2B),
          borderRadius:
          BorderRadius.circular(18),
        ),

        child: Row(
          children: [

            Container(
              width: 55,
              height: 55,

              decoration: BoxDecoration(
                color:
                Colors.green.withOpacity(0.15),

                borderRadius:
                BorderRadius.circular(15),
              ),

              child: Icon(
                icon,
                color: Colors.lightGreen,
                size: 28,
              ),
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
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 5),

                  Text(
                    subtitle,
                    style: const TextStyle(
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
              size: 17,
            ),
          ],
        ),
      ),
    );
  }
}


// =================================================================
// WORKOUT TIMER DIALOG
// =================================================================

class WorkoutTimerDialog extends StatefulWidget {
  final String workoutName;
  final int initialSeconds;

  const WorkoutTimerDialog({
    super.key,
    required this.workoutName,
    required this.initialSeconds,
  });

  @override
  State<WorkoutTimerDialog> createState() =>
      _WorkoutTimerDialogState();
}


// =================================================================
// TIMER STATE
// =================================================================

class _WorkoutTimerDialogState
    extends State<WorkoutTimerDialog> {

  Timer? _timer;

  late int _remainingSeconds;

  bool _isRunning = false;

  @override
  void initState() {
    super.initState();

    _remainingSeconds =
        widget.initialSeconds;

    // Automatically start timer
    _startTimer();
  }

  // =============================================================
  // START TIMER
  // =============================================================

  void _startTimer() {

    if (_isRunning) {
      return;
    }

    setState(() {
      _isRunning = true;
    });

    _timer = Timer.periodic(
      const Duration(seconds: 1),
          (timer) {

        if (_remainingSeconds > 0) {

          setState(() {
            _remainingSeconds--;
          });

        } else {

          _timer?.cancel();

          setState(() {
            _isRunning = false;
          });
        }
      },
    );
  }

  // =============================================================
  // STOP TIMER
  // =============================================================

  void _stopTimer() {

    _timer?.cancel();

    setState(() {
      _isRunning = false;
    });
  }

  // =============================================================
  // RESUME TIMER
  // =============================================================

  void _resumeTimer() {

    if (_remainingSeconds <= 0) {
      return;
    }

    _startTimer();
  }

  // =============================================================
  // RESET TIMER
  // =============================================================

  void _resetTimer() {

    _timer?.cancel();

    setState(() {

      _remainingSeconds =
          widget.initialSeconds;

      _isRunning = false;
    });
  }

  // =============================================================
  // FORMAT TIMER
  // =============================================================

  String _formatTime() {

    final int minutes =
        _remainingSeconds ~/ 60;

    final int seconds =
        _remainingSeconds % 60;

    return
      '${minutes.toString().padLeft(2, '0')}:'
          '${seconds.toString().padLeft(2, '0')}';
  }

  // =============================================================
  // DISPOSE
  // =============================================================

  @override
  void dispose() {

    _timer?.cancel();

    super.dispose();
  }

  // =============================================================
  // BUILD TIMER POPUP
  // =============================================================

  @override
  Widget build(BuildContext context) {

    return AlertDialog(
      backgroundColor:
      const Color(0xFF001500),

      shape:
      RoundedRectangleBorder(
        borderRadius:
        BorderRadius.circular(25),
      ),

      title: Column(
        children: [

          const Icon(
            Icons.timer,
            color: Colors.lightGreen,
            size: 55,
          ),

          const SizedBox(height: 10),

          Text(
            widget.workoutName,
            textAlign: TextAlign.center,

            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight:
              FontWeight.bold,
            ),
          ),

          const SizedBox(height: 5),

          const Text(
            "Workout Timer",
            style: TextStyle(
              color: Colors.grey,
              fontSize: 14,
            ),
          ),
        ],
      ),

      content: Column(
        mainAxisSize: MainAxisSize.min,

        children: [

          const SizedBox(height: 15),

          // =====================================================
          // TIMER
          // =====================================================

          Container(
            width: 200,
            height: 200,

            decoration: BoxDecoration(
              shape: BoxShape.circle,

              border: Border.all(
                color: Colors.lightGreen,
                width: 5,
              ),

              color: const Color(0xFF002300),
            ),

            child: Center(
              child: Text(
                _formatTime(),

                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 45,
                  fontWeight:
                  FontWeight.bold,
                ),
              ),
            ),
          ),

          const SizedBox(height: 25),

          // =====================================================
          // RUNNING STATUS
          // =====================================================

          Text(
            _isRunning
                ? "Workout in progress"
                : _remainingSeconds == 0
                ? "Workout completed!"
                : "Workout paused",

            style: TextStyle(
              color: _isRunning
                  ? Colors.lightGreen
                  : Colors.orange,

              fontSize: 14,
              fontWeight:
              FontWeight.bold,
            ),
          ),

          const SizedBox(height: 20),

          // =====================================================
          // STOP + RESUME
          // =====================================================

          Row(
            mainAxisAlignment:
            MainAxisAlignment.center,

            children: [

              // STOP
              Expanded(
                child: ElevatedButton.icon(
                  onPressed:
                  _isRunning
                      ? _stopTimer
                      : null,

                  icon: const Icon(
                    Icons.pause,
                  ),

                  label:
                  const Text("Stop"),

                  style:
                  ElevatedButton.styleFrom(
                    backgroundColor:
                    Colors.orange,

                    foregroundColor:
                    Colors.white,

                    padding:
                    const EdgeInsets.symmetric(
                      vertical: 12,
                    ),

                    shape:
                    RoundedRectangleBorder(
                      borderRadius:
                      BorderRadius.circular(15),
                    ),
                  ),
                ),
              ),

              const SizedBox(width: 10),

              // RESUME
              Expanded(
                child: ElevatedButton.icon(
                  onPressed:
                  !_isRunning &&
                      _remainingSeconds > 0
                      ? _resumeTimer
                      : null,

                  icon: const Icon(
                    Icons.play_arrow,
                  ),

                  label:
                  const Text("Resume"),

                  style:
                  ElevatedButton.styleFrom(
                    backgroundColor:
                    Colors.green,

                    foregroundColor:
                    Colors.white,

                    padding:
                    const EdgeInsets.symmetric(
                      vertical: 12,
                    ),

                    shape:
                    RoundedRectangleBorder(
                      borderRadius:
                      BorderRadius.circular(15),
                    ),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // =====================================================
          // RESET
          // =====================================================

          SizedBox(
            width: double.infinity,

            child: ElevatedButton.icon(
              onPressed: _resetTimer,

              icon: const Icon(
                Icons.restart_alt,
              ),

              label:
              const Text("Reset"),

              style:
              ElevatedButton.styleFrom(
                backgroundColor:
                Colors.red,

                foregroundColor:
                Colors.white,

                padding:
                const EdgeInsets.symmetric(
                  vertical: 12,
                ),

                shape:
                RoundedRectangleBorder(
                  borderRadius:
                  BorderRadius.circular(15),
                ),
              ),
            ),
          ),
        ],
      ),

      // ==========================================================
      // CLOSE BUTTON
      // ==========================================================

      actions: [

        TextButton(
          onPressed: () {

            _timer?.cancel();

            Navigator.pop(context);
          },

          child: const Text(
            "Close",

            style: TextStyle(
              color: Colors.lightGreen,
              fontSize: 15,
            ),
          ),
        ),
      ],
    );
  }
}