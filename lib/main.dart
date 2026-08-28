import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter/services.dart';
import 'app_routes.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Color(0xFF002300),
      statusBarIconBrightness: Brightness.light,
      statusBarBrightness: Brightness.dark,
      systemNavigationBarColor: Color(0xFF002300),
      systemNavigationBarIconBrightness: Brightness.light,
    ),
  );
  const FlutterSecureStorage secureStorage =
  FlutterSecureStorage();
  final String? isLoggedIn =
  await secureStorage.read(key: 'is_logged_in');
  runApp(
    FitPulseApp(
      isLoggedIn: isLoggedIn == 'true',
    ),
  );

}
class FitPulseApp extends StatelessWidget {
  final bool isLoggedIn;
  const FitPulseApp({super.key,
    required this.isLoggedIn,
  }
  );

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'FitPulse',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.green,
        ),
        useMaterial3: true,
      ),
      routes: AppRoutes.routes,

// If logged in → Home
// If not logged in → Login
      initialRoute:
      isLoggedIn ? AppRoutes.home : AppRoutes.login,
    );
  }
}

