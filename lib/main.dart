import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:dominga/screens/splashscreen.dart';
import 'package:dominga/screens/app/navbar.dart';
import 'package:dominga/theme/theme.dart';
import 'package:dominga/screens/app/crearAsesorias.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MaterialApp(home: CrearAsesoriasPage()));

  try {
    await Firebase.initializeApp(
      options: const FirebaseOptions(
        apiKey: "AIzaSyAX0shcUOOW1X7yCfhOjDicTvbVGAQS9xI",
        authDomain: "dominga-dce93.firebaseapp.com",
        projectId: "dominga-dce93",
        storageBucket: "dominga-dce93.firebasestorage.app",
        messagingSenderId: "403995118266",
        appId: "1:403995118266:web:13573fbbb5fcdcdd569083",
        measurementId: "G-KTJMEB7CG0",
      ),
    );
  } on FirebaseException catch (e) {
    if (e.code != 'duplicate-app') rethrow;
  }

  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
      home: const SplashScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return const NavBar();
  }
}
