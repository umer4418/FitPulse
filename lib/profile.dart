import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import 'app_routes.dart';

class Profile extends StatefulWidget {
const Profile({super.key});

@override
State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
// ==========================================================
// APP COLORS
// ==========================================================

static const Color backgroundColor =
Color(0xFF002300);

static const Color cardColor =
Color(0xFF0A3A0A);

static const Color primaryGreen =
Color(0xFF4CAF50);

static const Color lightGreen =
Color(0xFF81C784);

// ==========================================================
// SECURE STORAGE
// ==========================================================

final FlutterSecureStorage secureStorage =
const FlutterSecureStorage();

// ==========================================================
// USER DATA
// ==========================================================

String userName = 'User';
String userPhone = '';
String userHeight = '';
String userWeight = '';
String userFitnessGoal = '';
String userEmail = '';
String userImagePath = '';

// ==========================================================
// LOADING
// ==========================================================

bool isLoading = true;

// ==========================================================
// INIT STATE
// ==========================================================

@override
void initState() {
super.initState();
loadUserData();
}

// ==========================================================
// LOAD USER DATA
// ==========================================================

Future<void> loadUserData() async {
try {
final String? savedName =
await secureStorage.read(
key: 'user_name',
);

final String? savedPhone =
await secureStorage.read(
key: 'user_phone',
);

final String? savedHeight =
await secureStorage.read(
key: 'user_height',
);

final String? savedWeight =
await secureStorage.read(
key: 'user_weight',
);

final String? savedFitnessGoal =
await secureStorage.read(
key: 'user_fitness_goal',
);

final String? savedEmail =
await secureStorage.read(
key: 'user_email',
);

final String? savedImagePath =
await secureStorage.read(
key: 'user_profile_image',
);

if (!mounted) return;

setState(() {
userName = savedName ?? 'User';
userPhone = savedPhone ?? '';
userHeight = savedHeight ?? '';
userWeight = savedWeight ?? '';
userFitnessGoal = savedFitnessGoal ?? '';
userEmail = savedEmail ?? '';
userImagePath = savedImagePath ?? '';

isLoading = false;
});
} catch (e) {
if (!mounted) return;

setState(() {
isLoading = false;
});

ScaffoldMessenger.of(context).showSnackBar(
SnackBar(
content: Text(
'Error loading profile: $e',
),
backgroundColor: Colors.red,
),
);
}
}

// ==========================================================
// LOGOUT
// ==========================================================

Future<void> logout() async {
final bool? confirmLogout =
await showDialog<bool>(
context: context,

builder: (BuildContext context) {
return AlertDialog(
backgroundColor: cardColor,

title: const Text(
'Logout',
style: TextStyle(
color: Colors.white,
fontWeight: FontWeight.bold,
),
),

content: const Text(
'Are you sure you want to logout?',
style: TextStyle(
color: Colors.white70,
),
),

actions: [
TextButton(
onPressed: () {
Navigator.pop(context, false);
},

child: const Text(
'Cancel',
style: TextStyle(
color: lightGreen,
),
),
),

ElevatedButton(
onPressed: () {
Navigator.pop(context, true);
},

style: ElevatedButton.styleFrom(
backgroundColor: Colors.red,
foregroundColor: Colors.white,
),

child: const Text('Logout'),
),
],
);
},
);

if (confirmLogout != true) {
return;
}

// ========================================================
// REMOVE LOGIN SESSION
// ========================================================

await secureStorage.write(
key: 'is_logged_in',
value: 'false',
);

if (!mounted) return;

// ========================================================
// GO TO LOGIN
// ========================================================

Navigator.pushNamedAndRemoveUntil(
context,
AppRoutes.login,
(route) => false,
);
}

// ==========================================================
// PROFILE IMAGE
// ==========================================================

Widget buildProfileImage() {
// Check if image path exists
if (userImagePath.isNotEmpty) {
final File imageFile =
File(userImagePath);

if (imageFile.existsSync()) {
return CircleAvatar(
radius: 55,

backgroundColor: cardColor,

backgroundImage:
FileImage(imageFile),
);
}
}

// Default profile icon
return const CircleAvatar(
radius: 55,

backgroundColor: cardColor,

child: Icon(
Icons.person,
size: 65,
color: lightGreen,
),
);
}

// ==========================================================
// BUILD
// ==========================================================

@override
Widget build(BuildContext context) {
return Scaffold(
backgroundColor: backgroundColor,

// ========================================================
// APP BAR
// ========================================================

appBar: AppBar(
title: const Text(
'Profile',

style: TextStyle(
color: Colors.white,
fontWeight: FontWeight.bold,
),
),

centerTitle: true,

backgroundColor:
backgroundColor,

elevation: 0,

iconTheme:
const IconThemeData(
color: Colors.white,
),
),

// ========================================================
// BODY
// ========================================================

body: isLoading
? const Center(
child: CircularProgressIndicator(
color: primaryGreen,
),
)
    : RefreshIndicator(
onRefresh: loadUserData,

child: SingleChildScrollView(
physics:
const AlwaysScrollableScrollPhysics(),

padding:
const EdgeInsets.all(20),

child: Column(
children: [
// ==================================================
// PROFILE IMAGE
// ==================================================

Container(
padding:
const EdgeInsets.all(4),

decoration:
const BoxDecoration(
shape: BoxShape.circle,
color: primaryGreen,
),

child:
buildProfileImage(),
),

const SizedBox(height: 15),

// ==================================================
// USER NAME
// ==================================================

Text(
userName,

style:
const TextStyle(
fontSize: 25,
fontWeight:
FontWeight.bold,
color: Colors.white,
),
),

const SizedBox(height: 5),

// ==================================================
// USER EMAIL
// ==================================================

Text(
userEmail.isEmpty
? 'No email available'
    : userEmail,

style:
const TextStyle(
fontSize: 15,
color:
Colors.white70,
),
),

const SizedBox(height: 30),

// ==================================================
// PROFILE INFORMATION CARD
// ==================================================

Container(
width:
double.infinity,

padding:
const EdgeInsets.all(20),

decoration:
BoxDecoration(
color: cardColor,

borderRadius:
BorderRadius.circular(
18,
),

border: Border.all(
color: primaryGreen
    .withOpacity(0.5),

width: 1,
),

boxShadow: [
BoxShadow(
color: Colors.black
    .withOpacity(
0.25,
),

blurRadius: 10,

offset:
const Offset(
0,
5,
),
),
],
),

child: Column(
crossAxisAlignment:
CrossAxisAlignment.start,

children: [
// CARD TITLE
const Text(
'Profile Information',

style:
TextStyle(
fontSize: 20,
fontWeight:
FontWeight.bold,
color:
Colors.white,
),
),

const SizedBox(
height: 20,
),

// NAME
_profileItem(
icon:
Icons.person_outline,
title: 'Name',
value: userName,
),

const SizedBox(
height: 18,
),

// EMAIL
_profileItem(
icon:
Icons.email_outlined,
title: 'Email',
value:
userEmail.isEmpty
? 'No email available'
    : userEmail,
),

const SizedBox(
height: 18,
),

// PHONE
_profileItem(
icon:
Icons.phone_outlined,
title:
'Phone Number',
value:
userPhone.isEmpty
? 'No phone number'
    : userPhone,
),

const SizedBox(
height: 18,
),

// HEIGHT
_profileItem(
icon:
Icons.height,
title: 'Height',
value:
userHeight.isEmpty
? 'Not provided'
    : '$userHeight cm',
),

const SizedBox(
height: 18,
),

// WEIGHT
_profileItem(
icon:
Icons
    .monitor_weight_outlined,
title: 'Weight',
value:
userWeight.isEmpty
? 'Not provided'
    : '$userWeight kg',
),

const SizedBox(
height: 18,
),

// FITNESS GOAL
_profileItem(
icon:
Icons.fitness_center,
title:
'Fitness Goal',
value:
userFitnessGoal.isEmpty
? 'Not provided'
    : userFitnessGoal,
),
],
),
),

const SizedBox(height: 30),

// ==================================================
// EDIT PROFILE BUTTON
// ==================================================

SizedBox(
width: double.infinity,
height: 55,

child:
ElevatedButton.icon(
onPressed: () async {
await Navigator.pushNamed(
context,
AppRoutes.profileView,
);

// Reload profile after editing
loadUserData();
},

icon: const Icon(
Icons.edit,
),

label: const Text(
'Edit Profile',
style:
TextStyle(
fontSize: 17,
fontWeight:
FontWeight.bold,
),
),

style:
ElevatedButton.styleFrom(
backgroundColor:
primaryGreen,

foregroundColor:
Colors.white,

shape:
RoundedRectangleBorder(
borderRadius:
BorderRadius.circular(
12,
),
),
),
),
),

const SizedBox(height: 15),

// ==================================================
// LOGOUT BUTTON
// ==================================================

SizedBox(
width: double.infinity,
height: 55,

child:
ElevatedButton.icon(
onPressed: logout,

icon: const Icon(
Icons.logout,
),

label: const Text(
'Logout',
style:
TextStyle(
fontSize: 17,
fontWeight:
FontWeight.bold,
),
),

style:
ElevatedButton.styleFrom(
backgroundColor:
Colors.red.shade700,

foregroundColor:
Colors.white,

shape:
RoundedRectangleBorder(
borderRadius:
BorderRadius.circular(
12,
),
),
),
),
),

const SizedBox(height: 20),

// ==================================================
// SECURITY MESSAGE
// ==================================================

const Text(
'Your profile information is stored securely on your device.',

textAlign:
TextAlign.center,

style:
TextStyle(
fontSize: 12,
color:
Colors.white54,
),
),
],
),
),
),
);
}

// ==========================================================
// PROFILE ITEM BUILDER
// ==========================================================

Widget _profileItem({
required IconData icon,
required String title,
required String value,
}) {
return Row(
crossAxisAlignment:
CrossAxisAlignment.start,

children: [
// ICON
Container(
height: 45,
width: 45,

decoration:
BoxDecoration(
color: primaryGreen
    .withOpacity(0.15),

shape: BoxShape.circle,
),

child: Icon(
icon,
color: lightGreen,
size: 24,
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

style:
const TextStyle(
fontSize: 13,
color: Colors.white54,
),
),

const SizedBox(height: 3),

Text(
value,

style:
const TextStyle(
fontSize: 16,
fontWeight:
FontWeight.w500,
color: Colors.white,
),
),
],
),
),
],
);
}
}
