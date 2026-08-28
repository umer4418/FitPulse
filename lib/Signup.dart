import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:image_picker/image_picker.dart';

import 'app_routes.dart';

class Signup extends StatefulWidget {
const Signup({super.key});

@override
State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
// ==========================================================
// FORM KEY
// ==========================================================

final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

// ==========================================================
// TEXT CONTROLLERS
// ==========================================================

final TextEditingController nameController =
TextEditingController();

final TextEditingController phoneController =
TextEditingController();

final TextEditingController heightController =
TextEditingController();

final TextEditingController weightController =
TextEditingController();

final TextEditingController emailController =
TextEditingController();

final TextEditingController passwordController =
TextEditingController();

// ==========================================================
// SECURE STORAGE
// ==========================================================

final FlutterSecureStorage secureStorage =
const FlutterSecureStorage();

// ==========================================================
// IMAGE PICKER
// ==========================================================

final ImagePicker imagePicker = ImagePicker();

File? selectedImage;

// ==========================================================
// VARIABLES
// ==========================================================

String? selectedFitnessGoal;

bool obscurePassword = true;
bool isLoading = false;

// ==========================================================
// FITNESS GOALS
// ==========================================================

final List<String> fitnessGoals = [
'Weight Loss',
'Muscle Gain',
'Maintain Weight',
'Improve Fitness',
'Build Strength',
];

// ==========================================================
// DISPOSE
// ==========================================================

@override
void dispose() {
nameController.dispose();
phoneController.dispose();
heightController.dispose();
weightController.dispose();
emailController.dispose();
passwordController.dispose();

super.dispose();
}

// ==========================================================
// PICK PROFILE IMAGE
// ==========================================================

Future<void> pickImage() async {
try {
final XFile? image = await imagePicker.pickImage(
source: ImageSource.gallery,
imageQuality: 80,
);

if (image != null) {
setState(() {
selectedImage = File(image.path);
});
}
} catch (e) {
if (!mounted) return;

ScaffoldMessenger.of(context).showSnackBar(
SnackBar(
content: Text('Error selecting image: $e'),
backgroundColor: Colors.red,
),
);
}
}

// ==========================================================
// CREATE ACCOUNT
// ==========================================================

Future<void> createAccount() async {
// Validate all fields
if (!_formKey.currentState!.validate()) {
return;
}

// Check fitness goal
if (selectedFitnessGoal == null) {
ScaffoldMessenger.of(context).showSnackBar(
const SnackBar(
content: Text('Please select your fitness goal'),
backgroundColor: Colors.orange,
),
);

return;
}

setState(() {
isLoading = true;
});

try {
// ======================================================
// GET FORM DATA
// ======================================================

final String name =
nameController.text.trim();

final String phone =
phoneController.text.trim();

final String height =
heightController.text.trim();

final String weight =
weightController.text.trim();

final String email =
emailController.text.trim();

final String password =
passwordController.text;

final String fitnessGoal =
selectedFitnessGoal!;

// ======================================================
// CHECK EXISTING EMAIL
// ======================================================

final String? existingEmail =
await secureStorage.read(
key: 'user_email',
);

if (existingEmail != null &&
existingEmail.toLowerCase() ==
email.toLowerCase()) {
if (!mounted) return;

ScaffoldMessenger.of(context).showSnackBar(
const SnackBar(
content: Text(
'An account with this email already exists.',
),
backgroundColor: Colors.orange,
),
);

return;
}

// ======================================================
// SAVE USER DATA
// ======================================================

await secureStorage.write(
key: 'user_name',
value: name,
);

await secureStorage.write(
key: 'user_phone',
value: phone,
);

await secureStorage.write(
key: 'user_height',
value: height,
);

await secureStorage.write(
key: 'user_weight',
value: weight,
);

await secureStorage.write(
key: 'user_fitness_goal',
value: fitnessGoal,
);

await secureStorage.write(
key: 'user_email',
value: email,
);

// Password
await secureStorage.write(
key: 'user_password',
value: password,
);

// Save profile image path
if (selectedImage != null) {
await secureStorage.write(
key: 'user_profile_image',
value: selectedImage!.path,
);
}

// User is not logged in yet
await secureStorage.write(
key: 'is_logged_in',
value: 'false',
);

// ======================================================
// SUCCESS MESSAGE
// ======================================================

if (!mounted) return;

ScaffoldMessenger.of(context).showSnackBar(
const SnackBar(
content: Text(
'Account created successfully. Please login.',
),
backgroundColor: Colors.green,
),
);

// ======================================================
// GO TO LOGIN
// ======================================================

Navigator.pushReplacementNamed(
context,
AppRoutes.login,
);
} catch (e) {
if (!mounted) return;

ScaffoldMessenger.of(context).showSnackBar(
SnackBar(
content: Text(
'Error creating account: $e',
),
backgroundColor: Colors.red,
),
);
} finally {
if (mounted) {
setState(() {
isLoading = false;
});
}
}
}

// ==========================================================
// NAME VALIDATION
// ==========================================================

String? validateName(String? value) {
if (value == null || value.trim().isEmpty) {
return 'Please enter your name';
}

if (value.trim().length < 2) {
return 'Name must be at least 2 characters';
}

return null;
}

// ==========================================================
// PHONE VALIDATION
// ==========================================================

String? validatePhone(String? value) {
if (value == null || value.trim().isEmpty) {
return 'Please enter your phone number';
}

if (value.trim().length < 10) {
return 'Please enter a valid phone number';
}

return null;
}

// ==========================================================
// HEIGHT VALIDATION
// ==========================================================

String? validateHeight(String? value) {
if (value == null || value.trim().isEmpty) {
return 'Please enter your height';
}

final double? height =
double.tryParse(value.trim());

if (height == null || height <= 0) {
return 'Please enter a valid height';
}

return null;
}

// ==========================================================
// WEIGHT VALIDATION
// ==========================================================

String? validateWeight(String? value) {
if (value == null || value.trim().isEmpty) {
return 'Please enter your weight';
}

final double? weight =
double.tryParse(value.trim());

if (weight == null || weight <= 0) {
return 'Please enter a valid weight';
}

return null;
}

// ==========================================================
// EMAIL VALIDATION
// ==========================================================

String? validateEmail(String? value) {
if (value == null || value.trim().isEmpty) {
return 'Please enter your email';
}

final RegExp emailRegex =
RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

if (!emailRegex.hasMatch(value.trim())) {
return 'Please enter a valid email';
}

return null;
}

// ==========================================================
// PASSWORD VALIDATION
// ==========================================================

String? validatePassword(String? value) {
if (value == null || value.isEmpty) {
return 'Please enter your password';
}

if (value.length < 6) {
return 'Password must be at least 6 characters';
}

if (!RegExp(r'[A-Z]').hasMatch(value)) {
return 'Password must contain at least 1 uppercase letter';
}

if (!RegExp(r'[!@#\$%^&*(),.?":{}|<>_\-]')
    .hasMatch(value)) {
return 'Password must contain at least 1 special character';
}

return null;
}

// ==========================================================
// INPUT DECORATION
// ==========================================================

InputDecoration fieldDecoration({
required String label,
required String hint,
required IconData icon,
}) {
return InputDecoration(
labelText: label,
hintText: hint,

prefixIcon: Icon(icon),

border: OutlineInputBorder(
borderRadius: BorderRadius.circular(12),
),

enabledBorder: OutlineInputBorder(
borderRadius: BorderRadius.circular(12),
borderSide: BorderSide(
color: Colors.grey.shade400,
),
),

focusedBorder: OutlineInputBorder(
borderRadius: BorderRadius.circular(12),
borderSide: const BorderSide(
color: Colors.green,
width: 2,
),
),
);
}

// ==========================================================
// BUILD
// ==========================================================

@override
Widget build(BuildContext context) {
return Scaffold(
backgroundColor: Colors.white,

// ========================================================
// APP BAR
// ========================================================

appBar: AppBar(
title: const Text('Create Account'),
centerTitle: true,
backgroundColor: Colors.white,
elevation: 0,
),

// ========================================================
// BODY
// ========================================================

body: SafeArea(
child: SingleChildScrollView(
padding: const EdgeInsets.symmetric(
horizontal: 25,
vertical: 20,
),

child: Form(
key: _formKey,

child: Column(
crossAxisAlignment:
CrossAxisAlignment.stretch,

children: [
// ==================================================
// PROFILE PICTURE
// ==================================================

Center(
child: GestureDetector(
onTap: pickImage,

child: Stack(
children: [
CircleAvatar(
radius: 55,

backgroundColor:
Colors.green.shade100,

backgroundImage:
selectedImage != null
? FileImage(
selectedImage!,
)
    : null,

child:
selectedImage == null
? const Icon(
Icons.person,
size: 60,
color: Colors.green,
)
    : null,
),

Positioned(
right: 0,
bottom: 0,

child: Container(
padding:
const EdgeInsets.all(8),

decoration:
const BoxDecoration(
color: Colors.green,
shape: BoxShape.circle,
),

child: const Icon(
Icons.camera_alt,
color: Colors.white,
size: 20,
),
),
),
],
),
),
),

const SizedBox(height: 10),

const Text(
'Tap image to select profile picture',
textAlign: TextAlign.center,

style: TextStyle(
color: Colors.grey,
fontSize: 13,
),
),

const SizedBox(height: 25),

// ==================================================
// TITLE
// ==================================================

const Text(
'Join FitPulse',
textAlign: TextAlign.center,

style: TextStyle(
fontSize: 30,
fontWeight: FontWeight.bold,
color: Colors.green,
),
),

const SizedBox(height: 8),

const Text(
'Create your account to start your fitness journey',
textAlign: TextAlign.center,

style: TextStyle(
fontSize: 14,
color: Colors.grey,
),
),

const SizedBox(height: 30),

// ==================================================
// NAME
// ==================================================

TextFormField(
controller: nameController,

textCapitalization:
TextCapitalization.words,

validator: validateName,

decoration: fieldDecoration(
label: 'Name',
hint: 'Enter your name',
icon: Icons.person_outline,
),
),

const SizedBox(height: 18),

// ==================================================
// PHONE
// ==================================================

TextFormField(
controller: phoneController,

keyboardType:
TextInputType.phone,

validator: validatePhone,

decoration: fieldDecoration(
label: 'Phone Number',
hint: 'Enter your phone number',
icon: Icons.phone_outlined,
),
),

const SizedBox(height: 18),

// ==================================================
// HEIGHT
// ==================================================

TextFormField(
controller: heightController,

keyboardType:
const TextInputType.numberWithOptions(
decimal: true,
),

validator: validateHeight,

decoration: fieldDecoration(
label: 'Height',
hint: 'Enter height in cm',
icon: Icons.height,
),
),

const SizedBox(height: 18),

// ==================================================
// WEIGHT
// ==================================================

TextFormField(
controller: weightController,

keyboardType:
const TextInputType.numberWithOptions(
decimal: true,
),

validator: validateWeight,

decoration: fieldDecoration(
label: 'Weight',
hint: 'Enter weight in kg',
icon: Icons.monitor_weight_outlined,
),
),

const SizedBox(height: 18),

// ==================================================
// FITNESS GOAL
// ==================================================

DropdownButtonFormField<String>(
value: selectedFitnessGoal,

decoration: fieldDecoration(
label: 'Fitness Goal',
hint: 'Select your fitness goal',
icon: Icons.fitness_center,
),

items: fitnessGoals.map(
(String goal) {
return DropdownMenuItem<String>(
value: goal,
child: Text(goal),
);
},
).toList(),

onChanged: (String? value) {
setState(() {
selectedFitnessGoal = value;
});
},

validator: (String? value) {
if (value == null ||
value.isEmpty) {
return 'Please select your fitness goal';
}

return null;
},
),

const SizedBox(height: 18),

// ==================================================
// EMAIL
// ==================================================

TextFormField(
controller: emailController,

keyboardType:
TextInputType.emailAddress,

validator: validateEmail,

decoration: fieldDecoration(
label: 'Email',
hint: 'Enter your email',
icon: Icons.email_outlined,
),
),

const SizedBox(height: 18),

// ==================================================
// PASSWORD
// ==================================================

TextFormField(
controller: passwordController,

obscureText: obscurePassword,

validator: validatePassword,

decoration: InputDecoration(
labelText: 'Password',
hintText: 'Enter your password',

prefixIcon: const Icon(
Icons.lock_outline,
),

suffixIcon: IconButton(
icon: Icon(
obscurePassword
? Icons.visibility_off
    : Icons.visibility,
),

onPressed: () {
setState(() {
obscurePassword =
!obscurePassword;
});
},
),

border: OutlineInputBorder(
borderRadius:
BorderRadius.circular(12),
),

enabledBorder:
OutlineInputBorder(
borderRadius:
BorderRadius.circular(12),

borderSide: BorderSide(
color: Colors.grey.shade400,
),
),

focusedBorder:
OutlineInputBorder(
borderRadius:
BorderRadius.circular(12),

borderSide:
const BorderSide(
color: Colors.green,
width: 2,
),
),
),
),

const SizedBox(height: 10),

// ==================================================
// PASSWORD REQUIREMENTS
// ==================================================

const Text(
'Password requirements:',
style: TextStyle(
fontSize: 14,
fontWeight: FontWeight.bold,
),
),

const SizedBox(height: 5),

const Text(
'• At least 6 characters\n'
'• At least 1 uppercase letter (A-Z)\n'
'• At least 1 special character (!, @, #, \$, etc.)',

style: TextStyle(
fontSize: 13,
color: Colors.grey,
),
),

const SizedBox(height: 30),

// ==================================================
// CREATE ACCOUNT BUTTON
// ==================================================

SizedBox(
height: 55,

child: ElevatedButton(
onPressed:
isLoading
? null
    : createAccount,

style:
ElevatedButton.styleFrom(
backgroundColor:
Colors.green,

foregroundColor:
Colors.white,

shape:
RoundedRectangleBorder(
borderRadius:
BorderRadius.circular(12),
),
),

child: isLoading
? const SizedBox(
height: 25,
width: 25,

child:
CircularProgressIndicator(
color: Colors.white,
strokeWidth: 2,
),
)
    : const Text(
'Create Account',

style: TextStyle(
fontSize: 18,
fontWeight:
FontWeight.bold,
),
),
),
),

const SizedBox(height: 15),

// ==================================================
// LOGIN
// ==================================================

TextButton(
onPressed: () {
Navigator.pushReplacementNamed(
context,
AppRoutes.login,
);
},

child: const Text(
'Already have an account? Login',

style: TextStyle(
color: Colors.green,
fontWeight: FontWeight.bold,
),
),
),
],
),
),
),
),
);
}
}
