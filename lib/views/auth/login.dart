import 'package:cosmetics_1/core/design/app_colors.dart';
import 'package:cosmetics_1/core/logic/helper_methods.dart';
import 'package:cosmetics_1/core/widgets/app_button.dart';
import 'package:cosmetics_1/core/widgets/app_text_field.dart';
import 'package:cosmetics_1/views/auth/create_acount.dart';
import 'package:cosmetics_1/views/auth/forget_password.dart';
import 'package:cosmetics_1/views/view.dart';
import 'package:flutter/material.dart';
import 'package:country_code_picker/country_code_picker.dart';

class LoginView extends StatefulWidget {

  const LoginView({super.key});


  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {

  bool obscurePassword = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,

      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),

            child: Column(
              children: [
                const SizedBox(height: 35),

                // ================= IMAGES =================
                SizedBox(
                  height: 270,
                  width: double.infinity,

                  child: Stack(
                    alignment: Alignment.center,

                    children: [
                      // الأزرق - تحت خالص
                      Positioned(
                        left: 40,
                        top: 10,
                        child: ClipRRect(
                          // borderRadius: BorderRadius.circular(50),
                          child: Image.asset(
                            'assets/images/login_img.png',
                            height:240,
                            width: 284,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 5),

                // ================= TITLE =================
                const Text(
                  'Login Now',
                  style: TextStyle(
                    color: AppColors.navy,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                // ================= SUBTITLE =================
                const Text(
                  'Please enter the details below to continue',
                  style: TextStyle(
                    color: AppColors.mutedText,
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                  ),
                ),

                const SizedBox(height: 35),

                // ================= PHONE =================
                Row(
                  children: [
                    Container(
                      height: 55.06,
                      width: 72.82,
                      decoration: BoxDecoration(
                        border: Border.all(color: AppColors.borderGrey),
                        borderRadius: BorderRadius.circular(8),
                      ),

                      child: CountryCodePicker(
                        onChanged: (country) {},

                        initialSelection: 'EG',

                        favorite: const ['EG', 'SA', 'AE'],

                        showCountryOnly: true,
                        showOnlyCountryWhenClosed: false,

                        alignLeft: false,

                        padding: EdgeInsets.zero,

                        textStyle: const TextStyle(
                          color: AppColors.countryText,

                          fontSize: 11,
                        ),
                      ),
                    ),

                    const SizedBox(width: 5),

                    Expanded(
                      child: AppTextField(
                        keyboardType: TextInputType.phone,
                        labelText: 'Phone Number',
                        hintText: '01020304050',
                        labelStyle: const TextStyle(
                          color: AppColors.mutedText,
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                        ),
                        floatingLabelStyle: const TextStyle(
                          color: AppColors.mutedText,
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 8),

                // ================= PASSWORD =================
                AppTextField(
                  obscureText: obscurePassword,
                  hintText: 'Your Password',
                  hintStyle: const TextStyle(
                    color: AppColors.mutedText,
                    fontSize: 11,
                  ),
                  borderRadius: 6,
                  focusedBorderRadius: 6,
                  suffixIcon: IconButton(
                    onPressed: () {
                      setState(() {
                        obscurePassword = !obscurePassword;
                      });
                    },
                    icon: Icon(
                      obscurePassword
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      color: AppColors.iconGrey,
                      size: 20,
                    ),
                  ),
                ),

                // ================= FORGET PASSWORD =================
                Align(
                  alignment: AlignmentDirectional.centerEnd,

                  child: TextButton(
                    onPressed: () {
                      goTo(page: const ForgotPasswordView(), keepHistory: true);
                    },

                    child: const Text(
                      'Forget Password?',

                      style: TextStyle(color: AppColors.accentPink, fontSize: 10),
                    ),
                  ),
                ),

                const SizedBox(height: 15),

                // ================= LOGIN BUTTON =================
                AppButton(
                  text: 'Login',
                  backgroundColor: AppColors.accentPink,
                  fontSize: 13,
                  fontWeight: FontWeight.normal,
                  onPressed: () {
                    goTo(page: const HomeView());
                  },
                ),

                const SizedBox(height: 65),

                // ================= REGISTER =================
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,

                  children: [
                    const Text(
                      "Don't have an account? ",
                      style: TextStyle(color: AppColors.subtleText, fontSize: 10),
                    ),
                    SizedBox(width: 0,),
                    TextButton(
                      onPressed: () {
                        goTo(page: const CreateAccountView(), keepHistory: true);
                      },
                      child: const Text(
                        'Register',
                        style: TextStyle(
                          color: AppColors.accentPink,
                          fontSize: 10,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 5),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
