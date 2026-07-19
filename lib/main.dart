import 'package:easydent/firebase_options.dart';
import 'package:easydent/providers/app_provider.dart';
import 'package:easydent/screens/onboarding/onboarding_page.dart';
import 'package:easydent/screens/splash/splash_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const EasyDentApp());
}


class EasyDentApp extends StatelessWidget {

  const EasyDentApp({super.key});


  @override
  Widget build(BuildContext context) {

    return MultiProvider(

      providers: [

        ChangeNotifierProvider(
          create: (_) => AppProvider(),
        ),

      ],


      child: MaterialApp(

        debugShowCheckedModeBanner: false,

        title: 'EasyDent',

        theme: AppTheme.lightTheme,


        routes: {

          "/splash": (context) =>
              const SplashScreen(),


          "/onboarding": (context) =>
              const OnboardingPage(),


          // نضيفها لاحقاً عندما نعمل صفحة الدخول
          "/login": (context) =>
              const Scaffold(
                body: Center(
                  child: Text("Login"),
                ),
              ),

        },


        initialRoute: "/splash",

      ),

    );

  }
}