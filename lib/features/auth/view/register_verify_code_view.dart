import 'dart:async';

import 'package:cosmetics_1/core/design/app_colors.dart';
import 'package:cosmetics_1/core/utils/helper_methods.dart';
import 'package:cosmetics_1/core/widgets/app_button.dart';
import 'package:cosmetics_1/features/auth/viewmodel/auth_cubit.dart';
import 'package:cosmetics_1/features/auth/viewmodel/auth_state.dart';
import 'package:cosmetics_1/features/auth/view/login_view.dart';
import 'package:cosmetics_1/features/main_shell/view/home_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RegisterVerifyCodeView extends StatefulWidget {
  final String countryCode;
  final String phoneNumber;

  const RegisterVerifyCodeView({
    super.key,
    required this.countryCode,
    required this.phoneNumber,
  });

  @override
  State<RegisterVerifyCodeView> createState() => _RegisterVerifyCodeViewState();
}

class _RegisterVerifyCodeViewState extends State<RegisterVerifyCodeView> {
  final _code1Controller = TextEditingController();
  final _code2Controller = TextEditingController();
  final _code3Controller = TextEditingController();
  final _code4Controller = TextEditingController();

  static const int _initialSeconds = 36;
  int _remainingSeconds = _initialSeconds;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _timer?.cancel();
    setState(() {
      _remainingSeconds = _initialSeconds;
    });
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_remainingSeconds <= 1) {
        timer.cancel();
        if (mounted) {
          setState(() {
            _remainingSeconds = 0;
          });
        }
      } else if (mounted) {
        setState(() {
          _remainingSeconds--;
        });
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _code1Controller.dispose();
    _code2Controller.dispose();
    _code3Controller.dispose();
    _code4Controller.dispose();
    super.dispose();
  }

  String get _formattedTime {
    final seconds = _remainingSeconds.toString().padLeft(2, '0');
    return '0:$seconds';
  }

  String get _otpCode =>
      '${_code1Controller.text}${_code2Controller.text}${_code3Controller.text}${_code4Controller.text}'
          .trim();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 40),
              Center(
                child: Image.asset(
                  'assets/images/splash.png',
                  height: 62,
                  width: 67,
                ),
              ),
              const SizedBox(height: 40),
              const Text(
                'Verify Code',
                style: TextStyle(
                  color: AppColors.navy,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 40),
              Text(
                'We just sent a 4-digit verification code to\n'
                '${widget.countryCode} ${widget.phoneNumber}. Enter the code\n'
                'in the box below to continue.',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: AppColors.hintText,
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(height: 40),
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 13),
                  child: GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: const Text(
                      'Edit the number',
                      style: TextStyle(
                        color: AppColors.primaryPink,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _otpBox(_code1Controller),
                  const SizedBox(width: 12),
                  _otpBox(_code2Controller),
                  const SizedBox(width: 12),
                  _otpBox(_code3Controller),
                  const SizedBox(width: 12),
                  _otpBox(_code4Controller),
                ],
              ),
              const SizedBox(height: 43),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 13),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        const Text(
                          "Didn't receive a code? ",
                          style: TextStyle(
                            color: AppColors.navy,
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        GestureDetector(
                          onTap: _remainingSeconds == 0
                              ? () {
                                  context.read<AuthCubit>().resendOtp(
                                        countryCode: widget.countryCode,
                                        phoneNumber: widget.phoneNumber,
                                      );
                                  _startTimer();
                                }
                              : null,
                          child: Text(
                            'Resend',
                            style: TextStyle(
                              color: _remainingSeconds == 0
                                  ? AppColors.primaryPink
                                  : AppColors.resendPink,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                    Text(
                      _formattedTime,
                      style: const TextStyle(
                        color: AppColors.mutedText,
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 113),
              BlocConsumer<AuthCubit, AuthState>(
                listenWhen: (_, _) =>
                    ModalRoute.of(context)?.isCurrent == true,
                listener: (context, state) {
                  if (state is VerifyOtpSuccess) {
                    showAccountActivatedDialog(
                      context,
                      hasTokens: state.hasTokens,
                    );
                  } else if (state is ResendOtpSuccess) {
                    ScaffoldMessenger.of(context)
                      ..hideCurrentSnackBar()
                      ..showSnackBar(
                        const SnackBar(
                          content: Text('Verification code resent'),
                        ),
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
                    text: 'Done',
                    isLoading: state is AuthLoading,
                    onPressed: () {
                      final otp = _otpCode;
                      if (otp.length != 4) {
                        ScaffoldMessenger.of(context)
                          ..hideCurrentSnackBar()
                          ..showSnackBar(
                            const SnackBar(
                              content: Text('Please enter the 4-digit code'),
                            ),
                          );
                        return;
                      }
                      context.read<AuthCubit>().verifyOtp(
                            countryCode: widget.countryCode,
                            phoneNumber: widget.phoneNumber,
                            otpCode: otp,
                          );
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _otpBox(TextEditingController controller) {
    return SizedBox(
      height: 45,
      width: 45,
      child: TextField(
        controller: controller,
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        maxLength: 1,
        decoration: InputDecoration(
          counterText: '',
          contentPadding: EdgeInsets.zero,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: AppColors.accentPink),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: AppColors.accentPink),
          ),
        ),
      ),
    );
  }

  void showAccountActivatedDialog(
    BuildContext context, {
    required bool hasTokens,
  }) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          elevation: 0,
          child: Container(
            width: 360,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
            decoration: BoxDecoration(
              color: AppColors.scaffoldBg,
              borderRadius: BorderRadius.circular(30),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 85,
                  height: 85,
                  decoration: const BoxDecoration(
                    color: AppColors.lightPink,
                    shape: BoxShape.circle,
                  ),
                  padding: const EdgeInsets.all(7),
                  child: Container(
                    decoration: const BoxDecoration(
                      color: AppColors.primaryPink,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.check,
                      color: Colors.white,
                      size: 32,
                    ),
                  ),
                ),
                const SizedBox(height: 26),
                const Text(
                  'Account Activated!',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppColors.navy,
                  ),
                ),
                const SizedBox(height: 5),
                const Text(
                  'Congratulations! Your account\n'
                  'has been successfully activated',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    height: 1.5,
                    color: AppColors.hintText,
                  ),
                ),
                const SizedBox(height: 26),
                AppButton(
                  text: 'Go to home',
                  height: 60,
                  onPressed: () {
                    if (hasTokens) {
                      goTo(page: const HomeView());
                    } else {
                      goTo(page: const LoginView());
                    }
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
