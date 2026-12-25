import 'package:cosmetics_1/core/design/app_colors.dart';
import 'package:cosmetics_1/core/utils/helper_methods.dart';
import 'package:cosmetics_1/core/widgets/app_button.dart';
import 'package:cosmetics_1/core/widgets/app_text_field.dart';
import 'package:cosmetics_1/features/auth/viewmodel/auth_cubit.dart';
import 'package:cosmetics_1/features/auth/viewmodel/auth_state.dart';
import 'package:cosmetics_1/features/auth/view/login_view.dart';
import 'package:cosmetics_1/features/auth/view/register_verify_code_view.dart';
import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CreateAccountView extends StatefulWidget {
  const CreateAccountView({super.key});

  @override
  State<CreateAccountView> createState() => _CreateAccountViewState();
}

class _CreateAccountViewState extends State<CreateAccountView> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  String _countryCode = '+20';
  bool obscurePassword = true;
  bool obscureConfirmPassword = true;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(13),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  const SizedBox(height: 20),
                  Center(
                    child: Image.asset(
                      'assets/images/splash.png',
                      height: 62,
                      width: 67,
                    ),
                  ),
                  const SizedBox(height: 30),
                  const Text(
                    'Create Account',
                    style: TextStyle(
                      color: AppColors.navy,
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 40),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: AppTextField(
                      controller: _nameController,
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
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Please enter your name';
                        }
                        return null;
                      },
                    ),
                  ),
                  const SizedBox(height: 25),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: AppTextField(
                      controller: _emailController,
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
                      validator: (value) {
                        final email = value?.trim() ?? '';
                        final emailRegex = RegExp(
                          r'^[\w\-.]+@([\w\-]+\.)+[\w\-]{2,4}$',
                        );
                        if (!emailRegex.hasMatch(email)) {
                          return 'Please enter a valid email';
                        }
                        return null;
                      },
                    ),
                  ),
                  const SizedBox(height: 10),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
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
                            countryFilter: const [
                              'EG',
                              'SA',
                              'AE',
                              'RU',
                              'FR',
                            ],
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
                              final normalized = normalizePhone(value ?? '');
                              if (normalized.isEmpty ||
                                  !RegExp(r'^\d+$').hasMatch(normalized)) {
                                return 'Phone must contain digits only';
                              }
                              return null;
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 0),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: AppTextField(
                      controller: _passwordController,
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
                      validator: (value) {
                        if (value == null || value.length < 8) {
                          return 'Password must be at least 8 characters';
                        }
                        return null;
                      },
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: AppTextField(
                      controller: _confirmPasswordController,
                      obscureText: obscureConfirmPassword,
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
                            obscureConfirmPassword = !obscureConfirmPassword;
                          });
                        },
                        icon: Icon(
                          obscureConfirmPassword
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                          color: AppColors.iconGrey,
                          size: 20,
                        ),
                      ),
                      validator: (value) {
                        if (value != _passwordController.text) {
                          return 'Passwords do not match';
                        }
                        return null;
                      },
                    ),
                  ),
                  BlocConsumer<AuthCubit, AuthState>(
                    listenWhen: (_, _) =>
                        ModalRoute.of(context)?.isCurrent == true,
                    listener: (context, state) {
                      if (state is RegisterSuccess) {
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
                        text: 'Next',
                        backgroundColor: AppColors.accentPink,
                        fontSize: 13,
                        fontWeight: FontWeight.normal,
                        isLoading: state is AuthLoading,
                        onPressed: () {
                          if (_formKey.currentState?.validate() ?? false) {
                            context.read<AuthCubit>().register(
                                  username: _nameController.text,
                                  countryCode: _countryCode,
                                  phoneNumber: _phoneController.text,
                                  email: _emailController.text,
                                  password: _passwordController.text,
                                );
                          }
                        },
                      );
                    },
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        "Have an account? ",
                        style: TextStyle(
                          color: AppColors.subtleText,
                          fontSize: 10,
                        ),
                      ),
                      const SizedBox(width: 0),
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
