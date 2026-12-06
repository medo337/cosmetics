import 'package:cosmetics_1/core/design/app_colors.dart';
import 'package:cosmetics_1/core/logic/helper_methods.dart';
import 'package:cosmetics_1/core/widgets/app_button.dart';
import 'package:cosmetics_1/views/view.dart';
import 'package:flutter/material.dart';

class RegisterVerifyCodeView extends StatefulWidget {
  const RegisterVerifyCodeView({super.key});

  @override
  State<RegisterVerifyCodeView> createState() => _RegisterVerifyCodeViewState();
}

class _RegisterVerifyCodeViewState extends State<RegisterVerifyCodeView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 40),
              Center(
                child: Image.asset(
                  'assets/images/splash.png',
                  height: 62,
                  width: 67,
                ),
              ),
              SizedBox(height: 40),
              Text(
                'Verify Code',
                style: TextStyle(
                  color: AppColors.navy,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 40),
              Text(
                'We just sent a 4-digit verification code to\n your email amramer522@gmail.com. Enter\n the code in the box below to continue.',
                style: TextStyle(
                  color: AppColors.hintText,
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                ),
              ),
              SizedBox(height: 40),
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 13),
                  child: GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Text(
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
              SizedBox(height: 20,),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    height: 33,
                    width: 33,
                    child: TextField(
                      textAlign: TextAlign.center,
                      keyboardType: TextInputType.number,
                      maxLength: 1,
                      decoration: InputDecoration(
                        counterText: '',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide(
                            color: AppColors.accentPink,
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide(
                            color: AppColors.accentPink,
                          )
                        )
                      ),
                    ),
                  ),
                  SizedBox(width: 12,),
                  SizedBox(
                    height: 33,
                    width: 33,
                    child: TextField(
                      textAlign: TextAlign.center,
                      keyboardType: TextInputType.number,
                      maxLength: 1,
                      decoration: InputDecoration(
                          counterText: '',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: BorderSide(
                              color: AppColors.accentPink,
                            ),
                          ),
                          enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide: BorderSide(
                                color: AppColors.accentPink,
                              )
                          )
                      ),
                    ),
                  ),
                  SizedBox(width: 12,),
                  SizedBox(
                    height: 33,
                    width: 33,
                    child: TextField(
                      textAlign: TextAlign.center,
                      keyboardType: TextInputType.number,
                      maxLength: 1,
                      decoration: InputDecoration(
                          counterText: '',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: BorderSide(
                              color: AppColors.accentPink,
                            ),
                          ),
                          enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide: BorderSide(
                                color: AppColors.accentPink,
                              )
                          )
                      ),
                    ),
                  ),
                  SizedBox(width: 12,),
                  SizedBox(
                    height: 33,
                    width: 33,
                    child: TextField(
                      textAlign: TextAlign.center,
                      keyboardType: TextInputType.number,
                      maxLength: 1,
                      decoration: InputDecoration(
                          counterText: '',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: BorderSide(
                              color: AppColors.accentPink,
                            ),
                          ),
                          enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide: BorderSide(
                                color: AppColors.accentPink,
                              )
                          )
                      ),
                    ),
                  ),
          
                ],
              ),
              SizedBox(height: 43,),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 13),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
          
                    RichText(
                      text: const TextSpan(
                        children: [
                          TextSpan(
                            text: "Didn't receive a code? ",
                            style: TextStyle(
                              color: AppColors.navy,
                              fontSize: 12,
                              fontWeight: FontWeight.w500
                            ),
                          ),
                          TextSpan(
                            text: 'Resend',
                            style: TextStyle(
                              color: AppColors.resendPink,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
          
                    const Text(
                      '0:36',
                      style: TextStyle(
                        color: AppColors.mutedText,
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
          
              ),
              SizedBox(height: 113,),
              AppButton(
                text: 'Done',
                onPressed: () {
                  showAccountActivatedDialog(context);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  void showAccountActivatedDialog(BuildContext context) {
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
                    goTo(page: const HomeView());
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
