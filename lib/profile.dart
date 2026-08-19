import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import 'app_routes.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {

  // ============================================================
  // PROFILE DATA
  // ============================================================

  String profileName = "Umer";
  String profileEmail = "umer@example.com";
  String profilePhone = "";
  String profileMessage = "Fitness Enthusiast";

  String profileHeight = "175";
  String profileWeight = "70";

  File? selectedProfileImage;

  // ============================================================
  // PICK PROFILE IMAGE
  // ============================================================

  Future<void> pickProfileImage() async {
    final ImagePicker picker = ImagePicker();

    final XFile? image = await picker.pickImage(
      source: ImageSource.gallery,
    );

    if (image != null) {
      setState(() {
        selectedProfileImage = File(image.path);
      });
    }
  }

  // ============================================================
  // CREATE NEW PROFILE
  // ============================================================

  void showCreateProfile() {

    final TextEditingController nameController =
    TextEditingController();

    final TextEditingController emailController =
    TextEditingController();

    final TextEditingController phoneController =
    TextEditingController();

    final TextEditingController heightController =
    TextEditingController();

    final TextEditingController weightController =
    TextEditingController();

    final TextEditingController messageController =
    TextEditingController();

    File? newProfileImage;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF001500),

      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(30),
        ),
      ),

      builder: (context) {

        return StatefulBuilder(
          builder: (context, setModalState) {

            return Padding(
              padding: EdgeInsets.only(
                left: 20,
                right: 20,
                top: 25,
                bottom:
                MediaQuery.of(context).viewInsets.bottom + 20,
              ),

              child: SingleChildScrollView(
                child: Column(
                  children: [

                    // ==================================================
                    // TITLE
                    // ==================================================

                    const Text(
                      "Create New Profile",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 20),

                    // ==================================================
                    // PROFILE IMAGE
                    // ==================================================

                    GestureDetector(
                      onTap: () async {

                        final ImagePicker picker =
                        ImagePicker();

                        final XFile? image =
                        await picker.pickImage(
                          source: ImageSource.gallery,
                        );

                        if (image != null) {

                          setModalState(() {
                            newProfileImage =
                                File(image.path);
                          });
                        }
                      },

                      child: Stack(
                        children: [

                          Container(
                            width: 110,
                            height: 110,

                            decoration: BoxDecoration(
                              shape: BoxShape.circle,

                              border: Border.all(
                                color: Colors.lightGreen,
                                width: 3,
                              ),
                            ),

                            child: ClipOval(
                              child: newProfileImage != null
                                  ? Image.file(
                                newProfileImage!,
                                fit: BoxFit.cover,
                              )
                                  : Image.asset(
                                "assets/images/Umerpic.jpeg",
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),

                          // CAMERA BUTTON

                          Positioned(
                            bottom: 0,
                            right: 0,

                            child: Container(
                              width: 35,
                              height: 35,

                              decoration: BoxDecoration(
                                color: Colors.lightGreen,
                                shape: BoxShape.circle,

                                border: Border.all(
                                  color:
                                  const Color(0xFF001500),
                                  width: 3,
                                ),
                              ),

                              child: const Icon(
                                Icons.camera_alt,
                                color: Colors.black,
                                size: 18,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 10),

                    const Text(
                      "Tap image to upload",
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 12,
                      ),
                    ),

                    const SizedBox(height: 25),

                    // ==================================================
                    // NAME
                    // ==================================================

                    _profileTextField(
                      controller: nameController,
                      label: "Name",
                      hint: "Enter your name",
                      icon: Icons.person_outline,
                    ),

                    const SizedBox(height: 15),

                    // ==================================================
                    // EMAIL
                    // ==================================================

                    _profileTextField(
                      controller: emailController,
                      label: "Email",
                      hint: "Enter your email",
                      icon: Icons.email_outlined,
                      keyboardType:
                      TextInputType.emailAddress,
                    ),

                    const SizedBox(height: 15),

                    // ==================================================
                    // PHONE
                    // ==================================================

                    _profileTextField(
                      controller: phoneController,
                      label: "Phone Number",
                      hint: "Enter phone number",
                      icon: Icons.phone_outlined,
                      keyboardType:
                      TextInputType.phone,
                    ),

                    const SizedBox(height: 15),

                    // ==================================================
                    // HEIGHT
                    // ==================================================

                    _profileTextField(
                      controller: heightController,
                      label: "Height",
                      hint: "Enter height in cm",
                      icon: Icons.height,
                      keyboardType:
                      TextInputType.number,
                    ),

                    const SizedBox(height: 15),

                    // ==================================================
                    // WEIGHT
                    // ==================================================

                    _profileTextField(
                      controller: weightController,
                      label: "Weight",
                      hint: "Enter weight in kg",
                      icon:
                      Icons.monitor_weight_outlined,
                      keyboardType:
                      TextInputType.number,
                    ),

                    const SizedBox(height: 15),

                    // ==================================================
                    // MESSAGE
                    // ==================================================

                    _profileTextField(
                      controller: messageController,
                      label: "Message",
                      hint:
                      "Write something about yourself",
                      icon: Icons.message_outlined,
                      maxLines: 3,
                    ),

                    const SizedBox(height: 25),

                    // ==================================================
                    // CREATE PROFILE BUTTON
                    // ==================================================

                    SizedBox(
                      width: double.infinity,

                      child: ElevatedButton(

                        onPressed: () {

                          // NAME VALIDATION

                          if (nameController.text
                              .trim()
                              .isEmpty) {

                            ScaffoldMessenger.of(context)
                                .showSnackBar(
                              const SnackBar(
                                content: Text(
                                  "Please enter your name",
                                ),
                              ),
                            );

                            return;
                          }

                          // HEIGHT VALIDATION

                          if (heightController.text
                              .trim()
                              .isEmpty) {

                            ScaffoldMessenger.of(context)
                                .showSnackBar(
                              const SnackBar(
                                content: Text(
                                  "Please enter your height",
                                ),
                              ),
                            );

                            return;
                          }

                          // WEIGHT VALIDATION

                          if (weightController.text
                              .trim()
                              .isEmpty) {

                            ScaffoldMessenger.of(context)
                                .showSnackBar(
                              const SnackBar(
                                content: Text(
                                  "Please enter your weight",
                                ),
                              ),
                            );

                            return;
                          }

                          // SAVE PROFILE

                          setState(() {

                            profileName =
                                nameController.text
                                    .trim();

                            profileEmail =
                                emailController.text
                                    .trim();

                            profilePhone =
                                phoneController.text
                                    .trim();

                            profileHeight =
                                heightController.text
                                    .trim();

                            profileWeight =
                                weightController.text
                                    .trim();

                            profileMessage =
                                messageController.text
                                    .trim();

                            selectedProfileImage =
                                newProfileImage;
                          });

                          // CLOSE FORM

                          Navigator.pop(context);

                          // SUCCESS MESSAGE

                          ScaffoldMessenger.of(this.context)
                              .showSnackBar(
                            const SnackBar(
                              content: Text(
                                "Profile created successfully!",
                              ),
                            ),
                          );
                        },

                        style: ElevatedButton.styleFrom(

                          backgroundColor:
                          Colors.lightGreen,

                          foregroundColor:
                          Colors.black,

                          padding:
                          const EdgeInsets.symmetric(
                            vertical: 15,
                          ),

                          shape:
                          RoundedRectangleBorder(
                            borderRadius:
                            BorderRadius.circular(25),
                          ),
                        ),

                        child: const Text(
                          "Create Profile",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  // ============================================================
  // TEXT FIELD
  // ============================================================

  Widget _profileTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,

    TextInputType keyboardType =
        TextInputType.text,

    int maxLines = 1,
  }) {

    return TextField(
      controller: controller,

      keyboardType: keyboardType,

      maxLines: maxLines,

      style: const TextStyle(
        color: Colors.white,
      ),

      decoration: InputDecoration(

        labelText: label,

        hintText: hint,

        labelStyle: const TextStyle(
          color: Colors.lightGreen,
        ),

        hintStyle: const TextStyle(
          color: Colors.grey,
        ),

        prefixIcon: Icon(
          icon,
          color: Colors.lightGreen,
        ),

        filled: true,

        fillColor:
        const Color(0xFF2B2B2B),

        border: OutlineInputBorder(
          borderRadius:
          BorderRadius.circular(17),

          borderSide: BorderSide.none,
        ),

        focusedBorder:
        OutlineInputBorder(
          borderRadius:
          BorderRadius.circular(17),

          borderSide:
          const BorderSide(
            color: Colors.lightGreen,
            width: 2,
          ),
        ),
      ),
    );
  }

  // ============================================================
  // PROFILE IMAGE
  // ============================================================

  Widget buildProfileImage() {

    return Container(
      width: 105,
      height: 105,

      decoration: BoxDecoration(
        shape: BoxShape.circle,

        border: Border.all(
          color: Colors.lightGreen,
          width: 3,
        ),
      ),

      child: ClipOval(

        child: selectedProfileImage != null

            ? Image.file(
          selectedProfileImage!,
          fit: BoxFit.cover,
        )

            : Image.asset(
          "assets/images/umerpic.jpeg",
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  // ============================================================
  // BUILD
  // ============================================================

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor:
      const Color(0xFF002300),

      // ==========================================================
      // APP BAR
      // ==========================================================

      appBar: AppBar(

        backgroundColor:
        const Color(0xFF002300),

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

            itemBuilder: (context) => const [

              PopupMenuItem(
                value: 'settings',
                child: Text("Settings"),
              ),

              PopupMenuItem(
                value: 'logout',
                child: Text("Logout"),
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

          padding:
          const EdgeInsets.all(16),

          child: Column(

            children: [

              // ====================================================
              // PROFILE HEADER
              // ====================================================

              Container(

                width: double.infinity,

                padding:
                const EdgeInsets.all(20),

                decoration:
                BoxDecoration(

                  color:
                  const Color(0xFF001500),

                  borderRadius:
                  BorderRadius.circular(25),
                ),

                child: Column(

                  children: [

                    // PROFILE IMAGE

                    Stack(

                      children: [

                        buildProfileImage(),

                        // EDIT IMAGE BUTTON

                        Positioned(

                          bottom: 0,
                          right: 0,

                          child:
                          GestureDetector(

                            onTap:
                            pickProfileImage,

                            child:
                            Container(

                              width: 34,
                              height: 34,

                              decoration:
                              BoxDecoration(

                                color:
                                Colors.lightGreen,

                                shape:
                                BoxShape.circle,

                                border:
                                Border.all(

                                  color:
                                  const Color(
                                    0xFF001500,
                                  ),

                                  width: 3,
                                ),
                              ),

                              child:
                              const Icon(

                                Icons.edit,

                                color:
                                Colors.black,

                                size: 17,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 15),

                    // NAME

                    Text(

                      profileName,

                      style:
                      const TextStyle(

                        color:
                        Colors.white,

                        fontSize: 24,

                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 5),

                    // MESSAGE

                    Text(

                      profileMessage.isEmpty
                          ? "Fitness Enthusiast"
                          : profileMessage,

                      textAlign:
                      TextAlign.center,

                      style:
                      const TextStyle(

                        color:
                        Colors.grey,

                        fontSize: 14,
                      ),
                    ),

                    const SizedBox(height: 20),

                    // CREATE NEW PROFILE

                    SizedBox(

                      width: double.infinity,

                      child:
                      ElevatedButton(

                        onPressed:
                        showCreateProfile,

                        style:
                        ElevatedButton.styleFrom(

                          backgroundColor:
                          Colors.lightGreen,

                          foregroundColor:
                          Colors.black,

                          padding:
                          const EdgeInsets.symmetric(
                            vertical: 13,
                          ),

                          shape:
                          RoundedRectangleBorder(

                            borderRadius:
                            BorderRadius.circular(
                              25,
                            ),
                          ),
                        ),

                        child:
                        const Text(

                          "Create New Profile",

                          style:
                          TextStyle(

                            fontWeight:
                            FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              // ====================================================
              // FITNESS STATISTICS
              // ====================================================

              const Align(

                alignment:
                Alignment.centerLeft,

                child: Text(

                  "Fitness Statistics",

                  style:
                  TextStyle(

                    color:
                    Colors.white,

                    fontSize: 20,

                    fontWeight:
                    FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 15),

              Row(

                children: [

                  Expanded(

                    child:
                    _statCard(

                      icon:
                      Icons.fitness_center,

                      value:
                      "24",

                      title:
                      "Workouts",
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(

                    child:
                    _statCard(

                      icon:
                      Icons.local_fire_department,

                      value:
                      "8.4K",

                      title:
                      "Calories",
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              Row(

                children: [

                  Expanded(

                    child:
                    _statCard(

                      icon:
                      Icons.timer,

                      value:
                      "18h",

                      title:
                      "Workout Time",
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(

                    child:
                    _statCard(

                      icon:
                      Icons.trending_up,

                      value:
                      "12",

                      title:
                      "Day Streak",
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 25),

              // ====================================================
              // PERSONAL INFORMATION
              // ====================================================

              const Align(

                alignment:
                Alignment.centerLeft,

                child: Text(

                  "Personal Information",

                  style:
                  TextStyle(

                    color:
                    Colors.white,

                    fontSize: 20,

                    fontWeight:
                    FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 15),

              // NAME

              _infoTile(

                icon:
                Icons.person_outline,

                title:
                "Full Name",

                value:
                profileName,
              ),

              const SizedBox(height: 10),

              // EMAIL

              _infoTile(

                icon:
                Icons.email_outlined,

                title:
                "Email",

                value:
                profileEmail.isEmpty
                    ? "Not added"
                    : profileEmail,
              ),

              const SizedBox(height: 10),

              // PHONE

              _infoTile(

                icon:
                Icons.phone_outlined,

                title:
                "Phone Number",

                value:
                profilePhone.isEmpty
                    ? "Not added"
                    : profilePhone,
              ),

              const SizedBox(height: 10),

              // HEIGHT

              _infoTile(

                icon:
                Icons.height,

                title:
                "Height",

                value:
                profileHeight.isEmpty
                    ? "Not added"
                    : "$profileHeight cm",
              ),

              const SizedBox(height: 10),

              // WEIGHT

              _infoTile(

                icon:
                Icons.monitor_weight_outlined,

                title:
                "Weight",

                value:
                profileWeight.isEmpty
                    ? "Not added"
                    : "$profileWeight kg",
              ),

              const SizedBox(height: 25),

              // ====================================================
              // FITNESS GOAL
              // ====================================================

              const Align(

                alignment:
                Alignment.centerLeft,

                child: Text(

                  "Fitness Goal",

                  style:
                  TextStyle(

                    color:
                    Colors.white,

                    fontSize: 20,

                    fontWeight:
                    FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 15),

              Container(

                width: double.infinity,

                padding:
                const EdgeInsets.all(18),

                decoration:
                BoxDecoration(

                  color:
                  const Color(0xFF2B2B2B),

                  borderRadius:
                  BorderRadius.circular(20),
                ),

                child: Row(

                  children: [

                    Container(

                      width: 55,
                      height: 55,

                      decoration:
                      BoxDecoration(

                        color:
                        Colors.green
                            .withOpacity(0.15),

                        borderRadius:
                        BorderRadius.circular(16),
                      ),

                      child:
                      const Icon(

                        Icons.track_changes,

                        color:
                        Colors.lightGreen,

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

                            style:
                            TextStyle(

                              color:
                              Colors.white,

                              fontSize: 16,

                              fontWeight:
                              FontWeight.bold,
                            ),
                          ),

                          SizedBox(height: 5),

                          Text(

                            "Focus on strength and muscle growth",

                            style:
                            TextStyle(

                              color:
                              Colors.grey,

                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const Icon(

                      Icons.arrow_forward_ios,

                      color:
                      Colors.grey,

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

              // ==================================================
              // HOME
              // ==================================================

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

              // ==================================================
              // WORKOUT
              // ==================================================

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

              // ==================================================
              // MEAL
              // ==================================================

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

              // ==================================================
              // PROFILE
              // ==================================================

              GestureDetector(

                onTap: () {},

                child:
                Column(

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

          color:
          Colors.white,

          size:
          38,
        ),
      ),

      floatingActionButtonLocation:
      FloatingActionButtonLocation.centerDocked,
    );
  }

  // ============================================================
  // STAT CARD
  // ============================================================

  Widget _statCard({

    required IconData icon,

    required String value,

    required String title,
  }) {

    return Container(

      height: 125,

      padding:
      const EdgeInsets.all(15),

      decoration:
      BoxDecoration(

        color:
        const Color(0xFF2B2B2B),

        borderRadius:
        BorderRadius.circular(20),
      ),

      child:
      Column(

        crossAxisAlignment:
        CrossAxisAlignment.start,

        children: [

          Icon(

            icon,

            color:
            Colors.lightGreen,

            size:
            28,
          ),

          const Spacer(),

          Text(

            value,

            style:
            const TextStyle(

              color:
              Colors.white,

              fontSize:
              22,

              fontWeight:
              FontWeight.bold,
            ),
          ),

          const SizedBox(height: 3),

          Text(

            title,

            style:
            const TextStyle(

              color:
              Colors.grey,

              fontSize:
              12,
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // INFORMATION TILE
  // ============================================================

  Widget _infoTile({

    required IconData icon,

    required String title,

    required String value,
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
        BorderRadius.circular(17),
      ),

      child:
      Row(

        children: [

          Icon(

            icon,

            color:
            Colors.lightGreen,

            size:
            25,
          ),

          const SizedBox(width: 15),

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
                    Colors.grey,

                    fontSize:
                    11,
                  ),
                ),

                const SizedBox(height: 3),

                Text(

                  value,

                  style:
                  const TextStyle(

                    color:
                    Colors.white,

                    fontSize:
                    14,

                    fontWeight:
                    FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),

          const Icon(

            Icons.arrow_forward_ios,

            color:
            Colors.grey,

            size:
            14,
          ),
        ],
      ),
    );
  }
}