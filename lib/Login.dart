import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'signup.dart';
import 'app_routes.dart';

class Login extends StatefulWidget {
const Login({super.key});

@override
State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
final _formKey = GlobalKey<FormState>();

final TextEditingController emailController = TextEditingController();
final TextEditingController passwordController = TextEditingController();

final FlutterSecureStorage secureStorage =
const FlutterSecureStorage();

bool obscurePassword = true;
bool isLoading = false;

@override
void dispose() {
emailController.dispose();
passwordController.dispose();
super.dispose();
}

// LOGIN FUNCTION
Future<void> loginUser() async {
if (!_formKey.currentState!.validate()) {
return;
}

setState(() {
isLoading = true;
});

try {
final String email = emailController.text.trim();
final String password = passwordController.text;

// Read saved account information
final String? savedEmail =
await secureStorage.read(key: 'user_email');

final String? savedPassword =
await secureStorage.read(key: 'user_password');

// Check credentials
if (savedEmail == email && savedPassword == password) {
// Save login session
await secureStorage.write(
key: 'is_logged_in',
value: 'true',
);

if (!mounted) return;

ScaffoldMessenger.of(context).showSnackBar(
const SnackBar(
content: Text('Login successful'),
backgroundColor: Colors.green,
),
);

// Navigate to Home
Navigator.pushReplacementNamed(
context,
AppRoutes.home,
);
} else {
if (!mounted) return;

ScaffoldMessenger.of(context).showSnackBar(
const SnackBar(
content: Text('Invalid email or password'),
backgroundColor: Colors.red,
),
);
}
} catch (e) {
if (!mounted) return;

ScaffoldMessenger.of(context).showSnackBar(
SnackBar(
content: Text('Login error: $e'),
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

// EMAIL VALIDATION
String? validateEmail(String? value) {
if (value == null || value.trim().isEmpty) {
return 'Please enter your email';
}

final emailRegex =
RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

if (!emailRegex.hasMatch(value.trim())) {
return 'Please enter a valid email';
}

return null;
}

// PASSWORD VALIDATION
String? validatePassword(String? value) {
if (value == null || value.isEmpty) {
return 'Please enter your password';
}

if (value.length < 6) {
return 'Password must be at least 6 characters';
}

return null;
}

@override
Widget build(BuildContext context) {
return Scaffold(
backgroundColor: Colors.white,

body: SafeArea(
child: Center(
child: SingleChildScrollView(
padding: const EdgeInsets.symmetric(
horizontal: 25,
vertical: 30,
),

child: Form(
key: _formKey,

child: Column(
crossAxisAlignment: CrossAxisAlignment.stretch,
children: [
// LOGO
const Icon(
Icons.fitness_center,
size: 80,
color: Colors.green,
),

const SizedBox(height: 20),

// TITLE
const Text(
'FitPulse',
textAlign: TextAlign.center,
style: TextStyle(
fontSize: 32,
fontWeight: FontWeight.bold,
color: Colors.green,
),
),

const SizedBox(height: 8),

const Text(
'Login to continue your fitness journey',
textAlign: TextAlign.center,
style: TextStyle(
fontSize: 15,
color: Colors.grey,
),
),

const SizedBox(height: 40),

// EMAIL
TextFormField(
controller: emailController,
keyboardType: TextInputType.emailAddress,
validator: validateEmail,

decoration: InputDecoration(
labelText: 'Email',
hintText: 'Enter your email',

prefixIcon: const Icon(
Icons.email_outlined,
),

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
),
),

const SizedBox(height: 20),

// PASSWORD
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
obscurePassword = !obscurePassword;
});
},
),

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
),
),

const SizedBox(height: 30),

// LOGIN BUTTON
SizedBox(
height: 55,

child: ElevatedButton(
onPressed: isLoading ? null : loginUser,

style: ElevatedButton.styleFrom(
backgroundColor: Colors.green,
foregroundColor: Colors.white,

shape: RoundedRectangleBorder(
borderRadius: BorderRadius.circular(12),
),
),

child: isLoading
? const SizedBox(
height: 25,
width: 25,
child: CircularProgressIndicator(
color: Colors.white,
strokeWidth: 2,
),
)
    : const Text(
'Login',
style: TextStyle(
fontSize: 18,
fontWeight: FontWeight.bold,
),
),
),
),

const SizedBox(height: 20),

// CREATE ACCOUNT
SizedBox(
height: 55,

child: OutlinedButton(
onPressed: () {
Navigator.pushNamed(
context,
AppRoutes.signup,
);
},

style: OutlinedButton.styleFrom(
foregroundColor: Colors.green,

side: const BorderSide(
color: Colors.green,
width: 2,
),

shape: RoundedRectangleBorder(
borderRadius: BorderRadius.circular(12),
),
),

child: const Text(
'Create Account',
style: TextStyle(
fontSize: 17,
fontWeight: FontWeight.bold,
),
),
),
),

const SizedBox(height: 20),

const Text(
'Your login information is stored securely on your device.',
textAlign: TextAlign.center,
style: TextStyle(
fontSize: 12,
color: Colors.grey,
),
),
],
),
),
),
),
),
);
}
}
