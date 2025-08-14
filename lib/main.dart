import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:food_app/firebase_options.dart';
import 'package:food_app/providers/user_provider.dart';
import 'package:food_app/screens/home_screen.dart';
import 'package:food_app/screens/onboarding_screen.dart';
import 'package:food_app/screens/request_screen.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

void main(List<String> args) async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(
    MultiProvider(
      providers: [ChangeNotifierProvider(create: (context) => UserProvider())],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  final GoRouter _router = GoRouter(
    initialLocation: OnboardingScreen.path,
    routes: [
      GoRoute(path: HomeScreen.paht, builder: (context, state) => HomeScreen(),),
      GoRoute(
        path: OnboardingScreen.path,
        builder: (context, state) => OnboardingScreen(),
      ),

      GoRoute(
        path: RequestScreen.path,
        builder: (context, state) => RequestScreen(),
      ),
    ],
  );

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      routerConfig: _router,
    );
  }
}
