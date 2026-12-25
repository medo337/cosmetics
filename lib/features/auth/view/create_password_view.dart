import 'package:cosmetics_1/core/design/app_colors.dart';
import 'package:cosmetics_1/core/utils/helper_methods.dart';
import 'package:cosmetics_1/core/widgets/app_back_button.dart';
import 'package:cosmetics_1/core/widgets/app_button.dart';
import 'package:cosmetics_1/core/widgets/app_text_field.dart';
import 'package:cosmetics_1/features/auth/view/login_view.dart';
import 'package:flutter/material.dart';

class CreatePasswordView extends StatefulWidget {
  const CreatePasswordView({super.key});

  @override
  State<CreatePasswordView> createState() => _CreatePasswordViewState();
}

class _CreatePasswordViewState extends State<CreatePasswordView> {
  bool hidePassword = true;
  bool hideConfirmPassword = true;

  final TextEditingController passwordController = TextEditingController();

  final TextEditingController confirmPasswordController =
      TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 21),
            child: Column(
              children: [
                SizedBox(height: 40),

                // Back Button
                const AppBackButton(),

                SizedBox(height: 15),

                // Logo
                Image.asset('assets/images/splash.png', width: 67, height: 62),

                SizedBox(height: 40),

                // Title
                Text(
                  'Create Password',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: AppColors.navy,
                  ),
                ),

                SizedBox(height: 40),

                // Description
                Text(
                  'The password should have at least\n'
                  '6 characters.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    height: 1.6,
                    color: AppColors.hintText,
                  ),
                ),

                SizedBox(height: 80),

                // New Password
                AppTextField(
                  controller: passwordController,
                  obscureText: hidePassword,
                  cursorColor: AppColors.hintText,
                  hintText: 'New password',
                  hintStyle: TextStyle(
                    fontSize: 12,
                    color: AppColors.hintText,
                    fontWeight: FontWeight.w400,
                  ),
                  suffixIcon: IconButton(
                    onPressed: () {
                      setState(() {
                        hidePassword = !hidePassword;
                      });
                    },
                    icon: Icon(
                      hidePassword
                          ? Icons.visibility_outlined
                          : Icons.visibility_off_outlined,
                      size: 18,
                      color: AppColors.hintText,
                    ),
                  ),
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 13,
                  ),
                  enabledBorderColor: AppColors.borderLight,
                  focusedBorderColor: AppColors.borderLight,
                  focusedBorderRadius: 7,
                ),

                SizedBox(height: 12),

                // Confirm Password
                AppTextField(
                  controller: confirmPasswordController,
                  obscureText: hideConfirmPassword,
                  cursorColor: AppColors.hintText,
                  hintText: 'Confirm password',
                  hintStyle: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: AppColors.hintText,
                  ),
                  suffixIcon: IconButton(
                    onPressed: () {
                      setState(() {
                        hideConfirmPassword = !hideConfirmPassword;
                      });
                    },
                    icon: Icon(
                      hideConfirmPassword
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      size: 18,
                      color: AppColors.hintText,
                    ),
                  ),
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 13,
                  ),
                  enabledBorderColor: AppColors.borderLight,
                  focusedBorderColor: AppColors.borderLight,
                  focusedBorderRadius: 7,
                ),

                SizedBox(height: 71.88),

                // Confirm Button
                AppButton(
                  text: 'Confirm',
                  onPressed: () {
                    showPasswordCreatedDialog(context);
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void showPasswordCreatedDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          elevation: 0,
          child: Container(
            width: 360,
            height: 343,
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            decoration: BoxDecoration(
              color: AppColors.scaffoldBg,
              borderRadius: BorderRadius.circular(30),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Check Circle
                Container(
                  width: 85,
                  height: 85,
                  decoration: BoxDecoration(
                    color: AppColors.lightPink,
                    shape: BoxShape.circle,
                  ),
                  padding: EdgeInsets.all(7),
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColors.primaryPink,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(Icons.check, color: Colors.white, size: 32),
                  ),
                ),

                SizedBox(height: 26),

                // Title
                Text(
                  'Password Created!',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppColors.navy,
                  ),
                ),

                SizedBox(height: 5),

                // Description
                Text(
                  'Congratulations! Your password\n'
                  'has been successfully created',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    height: 1.5,
                    color: AppColors.hintText,
                  ),
                ),

                SizedBox(height: 26),

                // Return Button
                AppButton(
                  text: 'Return to login',
                  height: 60,
                  onPressed: () {
                    goTo(page: const LoginView());
                  },
                ),
                SizedBox(height: 2,)
              ],
            ),
          ),
        );
      },
    );
  }
}
