import 'package:cosmetics_1/core/design/app_colors.dart';
import 'package:cosmetics_1/core/utils/helper_methods.dart';
import 'package:cosmetics_1/core/widgets/app_back_button.dart';
import 'package:cosmetics_1/core/widgets/app_button.dart';
import 'package:cosmetics_1/core/widgets/app_text_field.dart';
import 'package:flutter/material.dart';
import 'package:cosmetics_1/features/auth/view/forgot_verify_code_view.dart';

class ForgotPasswordView extends StatefulWidget {
  const ForgotPasswordView({super.key});

  @override
  State<ForgotPasswordView> createState() => _ForgotPasswordViewState();
}

class _ForgotPasswordViewState extends State<ForgotPasswordView> {
  final TextEditingController phoneController = TextEditingController(
    text: '1022658997',
  );

  String countryCode = '+20';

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
                Image.asset(
                  'assets/images/splash.png',
                  width: 67,
                  height: 51.36,
                ),

                SizedBox(height: 45.32),

                // Title
                Text(
                  'Forget Password',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: AppColors.navy,
                  ),
                ),

                SizedBox(height: 40),

                // Description
                Text(
                  'Please enter your phone number below\n'
                  'to recovery your password.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    height: 1.6,
                    color: AppColors.hintText,
                  ),
                ),

                SizedBox(height: 45),

                // Phone Row
                Row(
                  children: [
                    // Country Code
                    Container(
                      height: 55.06,
                      width: 78.04,
                      decoration: BoxDecoration(
                        border: Border.all(color: AppColors.borderMuted),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          value: countryCode,
                          isExpanded: true,
                          icon: Icon(
                            Icons.keyboard_arrow_down,
                            size: 18,
                            color: AppColors.navy,
                          ),
                          padding: EdgeInsets.symmetric(horizontal: 10),
                          items: [
                            DropdownMenuItem(value: '+20', child: Text('+20')),
                            DropdownMenuItem(
                              value: '+966',
                              child: Text('+966'),
                            ),
                            DropdownMenuItem(
                              value: '+971',
                              child: Text('+971'),
                            ),
                            // DropdownMenuItem(value: '+1', child: Text('+1')),
                          ],
                          onChanged: (value) {
                            setState(() {
                              countryCode = value!;
                            });
                          },
                        ),
                      ),
                    ),

                    SizedBox(width: 5),

                    // Phone Number
                    Expanded(
                      child: AppTextField(
                        controller: phoneController,
                        keyboardType: TextInputType.phone,
                        cursorColor: AppColors.borderMuted,
                        labelText: 'Phone Number',
                        floatingLabelBehavior: FloatingLabelBehavior.auto,
                        labelStyle: TextStyle(
                          color: AppColors.labelMuted,
                          fontSize: 12,
                        ),
                        floatingLabelStyle: TextStyle(
                          color: AppColors.hintText,
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                        ),
                        filled: true,
                        fillColor: AppColors.scaffoldBg,
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 16,
                        ),
                        enabledBorderColor: AppColors.borderMuted,
                        focusedBorderColor: AppColors.borderLight,
                        focusedBorderRadius: 7,
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 56),

                // Next Button
                AppButton(
                  text: 'Next',
                  onPressed: () {
                    goTo(page: const VerifyCodeView(), keepHistory: true);
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
