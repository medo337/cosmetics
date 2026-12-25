import 'package:cosmetics_1/core/design/app_colors.dart';
import 'package:cosmetics_1/features/cart/viewmodel/cart_cubit.dart';
import 'package:cosmetics_1/features/cart/viewmodel/cart_state.dart';
import 'package:cosmetics_1/features/home/viewmodel/home_cubit.dart';
import 'package:cosmetics_1/features/home/viewmodel/home_state.dart';
import 'package:cosmetics_1/features/home/view/category_view.dart';
import 'package:cosmetics_1/features/home/view/home_page.dart';
import 'package:cosmetics_1/features/cart/view/cart_screen.dart';
import 'package:cosmetics_1/features/profile/view/profile_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:flutter_svg/flutter_svg.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  int currentPage = 0;

  // final titles = ['Home', 'Category', 'My_Cart', 'Profile'];
  final icons = ['home.svg', 'category.svg', 'my_cart.svg', 'profile.svg'];

  final pages = [HomePage(), CategoryView(), CartScreen(), ProfileView()];

  @override
  void initState() {
    super.initState();
    final homeCubit = context.read<HomeCubit>();
    if (homeCubit.state is HomeInitial) {
      homeCubit.loadHomeData();
    }
  }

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
            backgroundColor: AppColors.scaffoldBg,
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
                leading: index == 2
                    ? Stack(
                        clipBehavior: Clip.none,
                        children: [
                          SvgPicture.asset(
                            'assets/icons/${icons[index]}',
                            colorFilter: currentPage == index
                                ? const ColorFilter.mode(
                                    AppColors.primaryPink,
                                    BlendMode.srcIn,
                                  )
                                : null,
                          ),
                          Positioned(
                            top: -6,
                            right: -8,
                            child: BlocBuilder<CartCubit, CartState>(
                              builder: (context, state) {
                                if (state.totalCount == 0) {
                                  return const SizedBox.shrink();
                                }
                                return Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 5,
                                    vertical: 1,
                                  ),
                                  decoration: const BoxDecoration(
                                    color: AppColors.primaryPink,
                                    shape: BoxShape.circle,
                                  ),
                                  child: Text(
                                    '${state.totalCount}',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      )
                    : SvgPicture.asset(
                        'assets/icons/${icons[index]}',
                        colorFilter: currentPage == index
                            ? const ColorFilter.mode(
                                AppColors.primaryPink,
                                BlendMode.srcIn,
                              )
                            : null,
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