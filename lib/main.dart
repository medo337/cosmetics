import 'package:cosmetics_1/core/design/app_colors.dart';
import 'package:cosmetics_1/core/logic/helper_methods.dart';
import 'package:cosmetics_1/features/auth/logic/auth_cubit.dart';
import 'package:cosmetics_1/features/cart/logic/cart_cubit.dart';
import 'package:cosmetics_1/features/home/logic/home_cubit.dart';
import 'package:cosmetics_1/views/auth/splash.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => CartCubit()),
        BlocProvider(create: (_) => AuthCubit()),
        BlocProvider(create: (_) => HomeCubit()),
      ],
      child: MaterialApp(
      debugShowCheckedModeBanner: false,
      navigatorKey: navKey,
      home: const SplashView(),
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primaryPink),
        scaffoldBackgroundColor: AppColors.scaffoldBg,
        appBarTheme: const AppBarThemeData(centerTitle: true),
        textTheme: const TextTheme(bodyMedium: TextStyle(fontSize: 14)),
        cardTheme: CardThemeData(
          color: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(0)),
        ),
        dividerTheme: const DividerThemeData(color: AppColors.divider),
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            fixedSize: const Size.fromHeight(52),
            backgroundColor: AppColors.themeBlue,
            disabledBackgroundColor: AppColors.themeDisabledBlue.withValues(
              alpha: .40,
            ),
            disabledForegroundColor: AppColors.scaffoldBg,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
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
      ),
    );
  }
}
