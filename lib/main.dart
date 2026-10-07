import 'package:cosmetics_1/core/logic/helper_methods.dart';
import 'package:cosmetics_1/views/auth/create_acount.dart';
import 'package:cosmetics_1/views/auth/create_password_view.dart';
import 'package:cosmetics_1/views/auth/forget_password.dart';
import 'package:cosmetics_1/views/auth/login.dart';
import 'package:cosmetics_1/views/auth/on_boarding.dart';
import 'package:cosmetics_1/views/auth/splash.dart';

import 'package:cosmetics_1/views/auth/verify_code_view.dart';
import 'package:cosmetics_1/views/home/category.dart';
import 'package:cosmetics_1/views/home/home.dart';
import 'package:cosmetics_1/views/view.dart';

import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool? isLight;

  @override
  Widget build(BuildContext context) {

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      navigatorKey: navKey,
      home: SplashView(),
      // themeMode: isLight == null
      //     ? ThemeMode.system
      //     : isLight == true
      //     ? ThemeMode.light
      //     : ThemeMode.dark,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Color(0xffD9D9D9)),
        scaffoldBackgroundColor: Color(0xffD9D9D9),
        appBarTheme: AppBarThemeData(centerTitle: true),
        textTheme: TextTheme(bodyMedium: TextStyle(fontSize: 14)),
        cardTheme: CardThemeData(
          color: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(0)),
        ),
        dividerTheme: DividerThemeData(color: Colors.red, thickness: 10),
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            fixedSize: Size.fromHeight(52),
            backgroundColor: Color(0xff1C3877),
            disabledBackgroundColor: Color(0xff0063E6).withValues(alpha: .40),
            disabledForegroundColor: Color(0xffD9D9D9),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.circular(20),
            ),
          ),
        ),
        inputDecorationTheme: InputDecorationThemeData(
          floatingLabelBehavior: FloatingLabelBehavior.always,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
        ),
      ),

      darkTheme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        textTheme: TextTheme(bodyMedium: TextStyle(fontSize: 14)),
        cardTheme: CardThemeData(
          color: Colors.red,
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(0)),
        ),
        appBarTheme: AppBarThemeData(backgroundColor: Colors.transparent),
        dividerTheme: DividerThemeData(color: Colors.red, thickness: 10),
        inputDecorationTheme: InputDecorationThemeData(
          border: OutlineInputBorder(),
        ),
      ),
    );
  }
}
