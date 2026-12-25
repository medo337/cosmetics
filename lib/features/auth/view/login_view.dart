import 'package:cosmetics_1/core/design/app_colors.dart';
import 'package:cosmetics_1/core/utils/helper_methods.dart';
import 'package:cosmetics_1/core/widgets/app_button.dart';
import 'package:cosmetics_1/core/widgets/app_text_field.dart';
import 'package:cosmetics_1/features/auth/viewmodel/auth_cubit.dart';
import 'package:cosmetics_1/features/auth/viewmodel/auth_state.dart';
import 'package:cosmetics_1/features/auth/view/create_account_view.dart';
import 'package:cosmetics_1/features/auth/view/forgot_password_view.dart';
import 'package:cosmetics_1/features/auth/view/register_verify_code_view.dart';
import 'package:cosmetics_1/features/main_shell/view/home_view.dart';
import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final _formKey = GlobalKey<FormState>();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  String _countryCode = '+20';
  bool obscurePassword = true;

  @override
  void dispose() {
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Form(
              key: _formKey,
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
                        Positioned(
                          left: 40,
                          top: 10,
                          child: ClipRRect(
                            child: Image.asset(
                              'assets/images/login_img.png',
                              height: 240,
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
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        height: 55.06,
                        width: 72.82,
                        decoration: BoxDecoration(
                          border: Border.all(color: AppColors.borderGrey),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: CountryCodePicker(
                          onChanged: (country) {
                            _countryCode = country.dialCode ?? '+20';
                          },
                          initialSelection: 'EG',
                          countryFilter: const ['EG', 'SA', 'AE', 'RU', 'FR'],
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
                          controller: _phoneController,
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
                          validator: (value) {
                            if (value == null ||
                                normalizePhone(value).isEmpty) {
                              return 'Please enter your phone number';
                            }
                            return null;
                          },
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 8),

                  // ================= PASSWORD =================
                  AppTextField(
                    controller: _passwordController,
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
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your password';
                      }
                      return null;
                    },
                  ),

                  // ================= FORGET PASSWORD =================
                  Align(
                    alignment: AlignmentDirectional.centerEnd,
                    child: TextButton(
                      onPressed: () {
                        goTo(
                          page: const ForgotPasswordView(),
                          keepHistory: true,
                        );
                      },
                      child: const Text(
                        'Forget Password?',
                        style: TextStyle(
                          color: AppColors.accentPink,
                          fontSize: 10,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 15),

                  // ================= LOGIN BUTTON =================
                  BlocConsumer<AuthCubit, AuthState>(
                    listenWhen: (_, _) =>
                        ModalRoute.of(context)?.isCurrent == true,
                    listener: (context, state) {
                      if (state is LoginSuccess) {
                        goTo(page: const HomeView());
                      } else if (state is LoginNotVerified) {
                        ScaffoldMessenger.of(context)
                          ..hideCurrentSnackBar()
                          ..showSnackBar(
                            SnackBar(content: Text(state.message)),
                          );
                        goTo(
                          page: RegisterVerifyCodeView(
                            countryCode: state.countryCode,
                            phoneNumber: state.phoneNumber,
                          ),
                          keepHistory: true,
                        );
                      } else if (state is AuthError) {
                        ScaffoldMessenger.of(context)
                          ..hideCurrentSnackBar()
                          ..showSnackBar(
                            SnackBar(content: Text(state.message)),
                          );
                      }
                    },
                    builder: (context, state) {
                      return AppButton(
                        text: 'Login',
                        backgroundColor: AppColors.accentPink,
                        fontSize: 13,
                        fontWeight: FontWeight.normal,
                        isLoading: state is AuthLoading,
                        onPressed: () {
                          if (_formKey.currentState?.validate() ?? false) {
                            context.read<AuthCubit>().login(
                                  countryCode: _countryCode,
                                  phoneNumber: _phoneController.text,
                                  password: _passwordController.text,
                                );
                          }
                        },
                      );
                    },
                  ),

                  const SizedBox(height: 65),

                  // ================= REGISTER =================
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        "Don't have an account? ",
                        style: TextStyle(
                          color: AppColors.subtleText,
                          fontSize: 10,
                        ),
                      ),
                      const SizedBox(width: 0),
                      TextButton(
                        onPressed: () {
                          goTo(
                            page: const CreateAccountView(),
                            keepHistory: true,
                          );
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
      ),
    );
  }
}
