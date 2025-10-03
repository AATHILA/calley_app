import 'package:calley_app/dashboard.dart';
import 'package:calley_app/sign_in.dart';
import 'package:calley_app/sign_up.dart';
import 'package:flutter/material.dart';

import 'choose_language.dart';
import 'homepage.dart';
import 'testpage.dart';
import 'otp_verification.dart';

late double height;
late double width;
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    height=MediaQuery.of(context).size.height;
    width=MediaQuery.of(context).size.width;
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        primaryColor: const Color(0xFF2563EB),
        scaffoldBackgroundColor: const Color(0xFFF5F5F5),
      ),
      home:  HomePage(),
    );
  }
}

