import 'dart:math';

import 'package:cosmetics_1/core/design/app_colors.dart';
import 'package:cosmetics_1/core/utils/helper_methods.dart';
import 'package:cosmetics_1/core/widgets/app_button.dart';
import 'package:cosmetics_1/features/auth/view/login_view.dart';
import 'package:flutter/material.dart';

class OnBoardingView extends StatefulWidget {
  const OnBoardingView({super.key});

  @override
  State<OnBoardingView> createState() => _OnBoardingViewState();
}

class _OnBoardingViewState extends State<OnBoardingView> {

  final pages = [
    _Model(
      title: 'WELCOME!',
      subtitle:
          'Makeup has the power to transform your\nmood and empowers you to be a more\nconfident person.',
      img: 'assets/images/on_boarding1.jpg',
    ),
    _Model(
      title: 'SEARCH & PICK',
      subtitle:
          'We have dedicated set of products and\nroutines hand picked for every skin type.',
      img: 'assets/images/on_boarding2.jpg',
    ),
    _Model(
      title: 'PUSH NOTIFICATIONS ',
      subtitle:
      'Allow notifications for new makeup & \ncosmetics offers.',
      img: 'assets/images/traning.png',
    ),
  ];

  int currentPage = 0;
  final controller = PageController(initialPage: 0);

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      body: Stack(
        alignment: AlignmentDirectional.bottomCenter,
        children: [
          PageView(
            controller: controller,
            onPageChanged: (value) {
              currentPage = value;
              setState(() {});
            },
            children: List.generate(
              pages.length,
              (index) => Transform.translate(
                offset: Offset(0, -70),
                child: Center(
                  child: Transform.rotate(
                    angle: -pi / 20,
                    child: ClipPath(
                      clipper: BlobClipper(),
                      child: Image.asset(
                        pages[index].img,
                        height: 260,
                        width: 283,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),

          // SizedBox(height: 30,),

          // IgnorePointer(
          //   child: Container(
          //     height: double.infinity,
          //     width: double.infinity,
          //     decoration: BoxDecoration(
          //       gradient: LinearGradient(
          //         colors: [
          //           Colors.black.withValues(alpha: 0),
          //           Colors.black,
          //         ],
          //         begin: Alignment(0, -.27),
          //         end: AlignmentDirectional.bottomCenter,
          //       ),
          //     ),
          //   ),
          // ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: List.generate(
                  pages.length,
                  (index) => Padding(
                    padding: EdgeInsetsDirectional.only(
                      end: index == pages.length - 1 ? 0 : 34,
                    ),
                    child: Transform.rotate(
                      angle: index == currentPage ? pi / 4 : 0,
                      // child: Container(
                      //   height: 20,
                      //   width: 20,
                      //   decoration: BoxDecoration(
                      //     color: index == currentPage
                      //         ? Colors.white
                      //         : Colors.transparent,
                      //     border: Border.all(color: Colors.white),
                      //     borderRadius: BorderRadius.circular(2),
                      //   ),
                      // ),
                    ),
                  ),
                ),
              ),

              SizedBox(height: 24),

              Text(
                pages[currentPage].title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.navy,
                ),
              ),
              SizedBox(height: 5),
              Text(
                pages[currentPage].subtitle,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  color: AppColors.navy,
                ),
              ),

              SizedBox(height: 24),

              if (currentPage == pages.length - 1)
                AppButton(
                  text: "let's start!",
                  backgroundColor: AppColors.navy,
                  onPressed: () {
                    goTo(page: const LoginView());
                  },
                )
              else
                Container(
                  padding: EdgeInsets.all(9),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: .10),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: FloatingActionButton(
                    onPressed: () {
                      currentPage++;

                      controller.animateToPage(
                        currentPage,
                        duration: Duration(milliseconds: 500),
                        curve: Curves.easeInOut,
                      );

                      setState(() {});
                    },
                    elevation: 0,
                    backgroundColor: AppColors.navy,
                    child: Icon(Icons.arrow_forward_ios, color: Colors.white),
                  ),
                ),

              SizedBox(height: 120),
            ],
          ),
          if (currentPage < pages.length - 1)
            Positioned(
              top: 50,
              right: 20,
              child: TextButton(
                onPressed: () {
                  goTo(page: const LoginView());
                },
                child: const Text(
                  'Skip',
                  style: TextStyle(
                    color: AppColors.navy,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class BlobClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();

    path.moveTo(size.width * 0.35, 0);

    path.cubicTo(
      size.width * 0.10,
      0,
      0,
      size.height * 0.20,
      size.width * 0.05,
      size.height * 0.45,
    );

    path.cubicTo(
      size.width * 0.10,
      size.height * 0.75,
      size.width * 0.30,
      size.height,
      size.width * 0.55,
      size.height * 0.95,
    );

    path.cubicTo(
      size.width * 0.80,
      size.height * 0.90,
      size.width,
      size.height * 0.65,
      size.width * 0.95,
      size.height * 0.40,
    );

    path.cubicTo(
      size.width * 0.90,
      size.height * 0.15,
      size.width * 0.65,
      0,
      size.width * 0.35,
      0,
    );

    path.close();

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) {
    return false;
  }
}

class _Model {
  final String title, subtitle, img;

  _Model({required this.title, required this.subtitle, required this.img});
}
