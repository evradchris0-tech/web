import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:mobile_client/core/firebase/firebase_options.dart';
import 'package:mobile_client/features/user/view/login_screen.dart';
import 'package:mobile_client/features/user/viewmodel/auth_viewmodel.dart';
import 'package:mobile_client/shared/widgets/shell_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialise Firebase via firebase_options.dart
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // Load persisted auth (if any) before building the app
  await AuthViewModel.instance.loadFromDb();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Immo 360 Client',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 30, 64, 175),
        ),
      ),
      home: ValueListenableBuilder(
        valueListenable: AuthViewModel.instance.user,
        builder: (context, user, _) {
          if (user == null) return const LoginScreen();
          return const ShellScreen();
        },
      ),
    );
  }
}
