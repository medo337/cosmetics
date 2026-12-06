import 'package:cosmetics_1/core/design/app_colors.dart';
import 'package:cosmetics_1/core/logic/helper_methods.dart';
import 'package:cosmetics_1/core/widgets/app_button.dart';
import 'package:cosmetics_1/core/widgets/app_text_field.dart';
import 'package:cosmetics_1/views/auth/login.dart';
import 'package:cosmetics_1/views/auth/verify_code.dart';
import 'package:flutter/material.dart';
import 'package:country_code_picker/country_code_picker.dart';


class CreateAccountView extends StatefulWidget {
  const CreateAccountView({super.key});

  @override
  State<CreateAccountView> createState() => _CreateAccountViewState();
}

class _CreateAccountViewState extends State<CreateAccountView> {
  bool obscurePassword = true;

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(13),
            child: Column(
              children: [
                SizedBox(height: 20),
                Center(
                  child: Image.asset(
                    'assets/images/splash.png',
                    height: 62,
                    width: 67,
                  ),
                ),
                SizedBox(height: 30),
                Text(
                  'Create Account',
                  style: TextStyle(
                    color: AppColors.navy,
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 40,),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: AppTextField(
                    keyboardType: TextInputType.name,
                    labelText: 'Your Name',
                    hintText: 'Sara Samer',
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
                SizedBox(height: 25,),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: AppTextField(
                    keyboardType: TextInputType.emailAddress,
                    labelText: 'Email ',
                    hintText: 'amramer522@gmail.com',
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
                SizedBox(height: 10,),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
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
                ),
                SizedBox(height: 0,),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: AppTextField(
                    obscureText: obscurePassword,
                    hintText: 'Create your password',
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
                ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: AppTextField(
                    obscureText: obscurePassword,
                    hintText: 'Confirm password',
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
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined,
                        color: AppColors.iconGrey,
                        size: 20,
                      ),
                    ),
                  ),
                ),
                AppButton(
                  text: 'Next',
                  backgroundColor: AppColors.accentPink,
                  fontSize: 13,
                  fontWeight: FontWeight.normal,
                  onPressed: () {
                    goTo(
                      page: const RegisterVerifyCodeView(),
                      keepHistory: true,
                    );
                  },
                ),
                SizedBox(height: 20,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,

                  children: [
                    const Text(
                      "Have an account? ",
                      style: TextStyle(color: AppColors.subtleText, fontSize: 10),
                    ),
                    SizedBox(width: 0,),
                    TextButton(
                      onPressed: () {
                        goTo(page: const LoginView());
                      },
                      child: const Text(
                        'Login',
                        style: TextStyle(
                          color: AppColors.accentPink,
                          fontSize: 10,
                        ),
                      ),
                    ),
                  ],

                ),
                SizedBox(height: 5,),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
