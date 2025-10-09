import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:runnerly_app/constructor.dart';
import 'package:runnerly_app/controllers/login.dart';
import 'package:runnerly_app/screens/challenge.dart';
import 'package:runnerly_app/screens/home.dart';
import 'package:runnerly_app/screens/leaderboard.dart';
import 'package:runnerly_app/screens/log_run.dart';
import 'package:runnerly_app/screens/login.dart';
import 'package:runnerly_app/screens/my_runs.dart';
import 'package:runnerly_app/screens/register.dart';
import 'package:runnerly_app/screens/splash.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Runnerly App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        textTheme: Theme.of(context).textTheme.apply(fontFamily: 'Poppins'),
        primaryTextTheme: Theme.of(context).primaryTextTheme.apply(fontFamily: 'Poppins'),
        primaryColor: Constructor.runnerDarkBlue,
        scaffoldBackgroundColor: Constructor.runnerDarkBlue,
        colorScheme: const ColorScheme.dark(
          primary: Constructor.runnerOrange,
          secondary: Constructor.runnerOrange,
        ),
      ),
      initialRoute: '/splash', 
      getPages: [
        GetPage(
          name: '/splash',
          page: () => const SplashScreen(),
          transition: Transition.fadeIn, 
        ),
        GetPage(
          name: '/login',
          page: () => const LoginScreen(),
          binding: BindingsBuilder(() {
            Get.put(LoginController());
          }),
        ),
        GetPage(
          name: '/register',
          page: () => const RegisterScreen(),
          transition: Transition.rightToLeftWithFade,
        ),
        GetPage(
          name: '/home',
          page: () => const HomeScreen(),
          transition: Transition.circularReveal, 
        ),
        GetPage(
          name: '/my_runs', 
          page: () => const MyRunsScreen(),
          transition: Transition.rightToLeft
        ),
        GetPage(
          name: '/log_run', 
          page: () => const LogRunScreen(),
          transition: Transition.rightToLeft
        ),
        GetPage(
          name: '/challenges', 
          page: () => const ChallengesScreen(),
          transition: Transition.rightToLeft
        ),
        GetPage(
          name: '/leaderboard', 
          page: () => const LeaderboardScreen(),
          transition: Transition.rightToLeft
        ),
      ],
    );
  }
}

