import 'package:cosmetics_1/core/design/app_colors.dart';
import 'package:cosmetics_1/core/utils/helper_methods.dart';
import 'package:cosmetics_1/core/widgets/app_back_button.dart';
import 'package:cosmetics_1/core/widgets/app_button.dart';
import 'package:flutter/material.dart';
import 'package:cosmetics_1/features/auth/view/create_password_view.dart';


class VerifyCodeView extends StatefulWidget {
  const VerifyCodeView({super.key});

  @override
  State<VerifyCodeView> createState() => _VerifyCodeViewState();
}

class _VerifyCodeViewState extends State<VerifyCodeView> {
  final TextEditingController code1Controller = TextEditingController();
  final TextEditingController code2Controller = TextEditingController();
  final TextEditingController code3Controller = TextEditingController();
  final TextEditingController code4Controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 13),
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
                  height: 62,
                ),

                SizedBox(height: 40),

                // Title
                Text(
                  'Verify Code',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: AppColors.navy,
                  ),
                ),

                SizedBox(height: 40),

                // Description
                Text(
                  'We just sent a 4-digit verification code to\n'
                      '+20 1022658997. Enter the code in the box\n'
                      'below to continue.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    height: 1.6,
                    color: AppColors.hintText,
                  ),
                ),

                SizedBox(height: 40),
                // Edit Number
                Align(
                  alignment: Alignment.centerLeft,
                  child: GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Text(
                      'Edit the number',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primaryPink,
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 20),

                // Code Fields
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    codeBox(code1Controller),
                    SizedBox(width: 12),
                    codeBox(code2Controller),
                    SizedBox(width: 12),
                    codeBox(code3Controller),
                    SizedBox(width: 12),
                    codeBox(code4Controller),
                  ],
                ),

                SizedBox(height: 43),

                // Resend
                Row(
                  children: [
                    Text(
                      "Didn't receive a code? ",
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: AppColors.navy,
                      ),
                    ),

                    GestureDetector(
                      onTap: () {
                        // Resend code
                      },
                      child: Text(
                        'Resend',
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.resendPink,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),

                    Spacer(),

                    Text(
                      '0:36',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: AppColors.hintText,
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 113),

                // Done Button
                AppButton(
                  text: 'Done',
                  onPressed: () {
                    goTo(page: const CreatePasswordView(), keepHistory: true);
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget codeBox(TextEditingController controller) {
    return SizedBox(
      width: 45,
      height: 45,
      child: TextField(
        controller: controller,
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        maxLength: 1,
        cursorColor: AppColors.primaryPink,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: AppColors.navy,
        ),
        decoration: InputDecoration(
          counterText: '',
          contentPadding: EdgeInsets.zero,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(7),
            borderSide: BorderSide(
              color: AppColors.borderMuted,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(7),
            borderSide: BorderSide(
              color: AppColors.primaryPink,
            ),
          ),
        ),
      ),
    );
  }
}