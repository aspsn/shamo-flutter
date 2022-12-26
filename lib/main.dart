import 'package:bwashamo/pages/home/main_page.dart';
import 'package:bwashamo/pages/sign_in_page.dart';
import 'package:bwashamo/pages/sign_up_page.dart';
import 'package:bwashamo/pages/splash_page.dart';
import 'package:flutter/material.dart';
import 'theme.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  // const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: {
        '/': (context) => SplashPage(),
        '/sign-in': (context) => SignIn(),
        '/sign-up': (context) => SignUp(),
        '/home': (context) => MainPage(),
      },
    );
  }
}
