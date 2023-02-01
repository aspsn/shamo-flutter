import 'package:bwashamo/pages/cart_page.dart';
import 'package:bwashamo/pages/checkout_page.dart';
import 'package:bwashamo/pages/checkout_success_page.dart';
import 'package:bwashamo/pages/detail_chat_page.dart';
import 'package:bwashamo/pages/edit_profile_page.dart';
import 'package:bwashamo/pages/home/main_page.dart';
import 'package:bwashamo/pages/product_page.dart';
import 'package:bwashamo/pages/sign_in_page.dart';
import 'package:bwashamo/pages/sign_up_page.dart';
import 'package:bwashamo/pages/splash_page.dart';
import 'package:bwashamo/providers/auth_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (context) => AuthProvider(),
        )
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        routes: {
          '/': (context) => const SplashPage(),
          '/sign-in': (context) => const SignIn(),
          '/sign-up': (context) => SignUp(),
          '/home': (context) => const MainPage(),
          '/detail-chat': (context) => const DetailChat(),
          '/edit-profile': (context) => const EditProfilePage(),
          '/product': (context) => const ProductPage(),
          '/cart': (context) => const CartPage(),
          '/checkout': (context) => const CheckoutPage(),
          '/checkout-success': (context) => const CheckoutSuccessPage(),
        },
      ),
    );
  }
}
