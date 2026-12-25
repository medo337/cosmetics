import 'package:cosmetics_1/core/design/app_colors.dart';
import 'package:cosmetics_1/core/utils/helper_methods.dart';
import 'package:flutter/material.dart';
import 'package:cosmetics_1/features/onboarding/view/on_boarding_view.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {



  @override
  void initState(){
    super.initState();
    goTo(page: const OnBoardingView(), seconds: 2);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Align(

              alignment: AlignmentDirectional.center,
            ),
            Image.asset('assets/images/splash.png',height: 200,width: 200,),
            Text(
              'C O S M E T I C S',

              style: TextStyle(
                color: AppColors.navy,
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 5,),
            Text(
              'the company for women',
              style: TextStyle(
                color: AppColors.navy,
                fontSize: 8,
                fontWeight: FontWeight.w300,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
