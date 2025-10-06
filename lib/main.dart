import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'ui/splash/splash_screen.dart';
import 'ui/home/home_screen.dart';
import 'auth/login_screen.dart';
import 'auth/registrar_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(); // ✅ Inicializa Firebase correctamente

  runApp(const PillsOClockApp());
}

class PillsOClockApp extends StatelessWidget {
  const PillsOClockApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PillsO\'Clock',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFF6C63FF),
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF6C63FF)),
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/login': (context) => const LoginScreen(),
        '/register': (context) => const RegistrarScreen(),
        '/home': (context) => const HomeScreen(),
      },
    );
  }
}
