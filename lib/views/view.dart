import 'package:cosmetics_1/views/home/category.dart';
import 'package:cosmetics_1/views/home/home.dart';
import 'package:cosmetics_1/views/home/my_cart.dart';
import 'package:cosmetics_1/views/home/profile.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:flutter_svg/flutter_svg.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  int currentPage = 2;

  // final titles = ['Home', 'Category', 'My_Cart', 'Profile'];
  final icons = ['home.svg', 'category.svg', 'my_cart.svg', 'profile.svg'];

  final pages = [HomePage(), CategoryView(), MyCartView(), ProfileView()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[currentPage],
      floatingActionButton: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: ClipRRect(
          borderRadius: BorderRadiusGeometry.circular(25),
          child: GNav(

            selectedIndex: currentPage,
            tabMargin: EdgeInsets.symmetric(vertical: 16),
            backgroundColor: Color(0xffD9D9D9),
            activeColor: Colors.white,
            iconSize: 24,
            textSize: 12,
            // tabBackgroundColor: Colors.black,
            gap: 3,
            padding: EdgeInsetsGeometry.symmetric(horizontal: 20, vertical: 10),
            onTabChange: (value) {
              currentPage = value;
              setState(() {});
            },
            tabs: List.generate(
              pages.length,
                  (index) => GButton(
                icon: Icons.home,
                leading: SvgPicture.asset(
                  'assets/icons/${icons[index]}',
                  color: currentPage == index ? Color(0xffD75D72) : null,
                ),
                // text: titles[index],
                // margin: currentPage == 0 && index == 0
                //     ? EdgeInsetsDirectional.only(start: 6)
                //     : currentPage == 3 && index == 3
                //     ? EdgeInsetsDirectional.only(end: 6)
                //     : null,
              ),
            ),
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}