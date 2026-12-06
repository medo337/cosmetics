import 'package:cosmetics_1/core/design/app_colors.dart';
import 'package:cosmetics_1/features/cart/data/cart_item.dart';
import 'package:cosmetics_1/features/cart/logic/cart_cubit.dart';
import 'package:cosmetics_1/features/cart/logic/cart_state.dart';
import 'package:cosmetics_1/features/home/data/product_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomePage> {
  final list1 = Product.topRatedProducts;
  final list2 = Product.mostOrderedProducts;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(13),
            child: Column(
              children: [
                TextFormField(
                  cursorColor: AppColors.navy,
                  decoration: InputDecoration(
                    hintText: "Search",
                    hintStyle: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: AppColors.hintText,
                    ),
                    suffixIcon: IconButton(
                      onPressed: () {},
                      icon: SvgPicture.asset(
                        "assets/icons/search-icon.svg",
                        fit: BoxFit.scaleDown,
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(25),
                      borderSide: BorderSide(color: AppColors.searchBorder),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: AppColors.searchBorder),
                      borderRadius: BorderRadius.circular(25),
                    ),
                  ),
                ),
                SizedBox(height: 13),
                Image.asset("assets/images/image_cosmatics_home.png"),
                SizedBox(height: 26),
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: Text(
                    "Top rated products",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppColors.navy,
                    ),
                  ),
                ),
                SizedBox(height: 14),
                GridView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 15,
                    mainAxisSpacing: 15,
                    childAspectRatio: .7,
                  ),
                  itemBuilder: (context, index) => _Items(model: list1[index]),
                  itemCount: list1.length,
                ),
                SizedBox(height: 42),
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: Text(
                    "Most ordered Products",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppColors.navy,
                    ),
                  ),
                ),
                SizedBox(height: 16),
                GridView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 15,
                    mainAxisSpacing: 15,
                    childAspectRatio: .7,
                  ),
                  itemBuilder: (context, index) => _Items(model: list2[index]),
                  itemCount: list2.length,
                ),
                SizedBox(height: 77),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Items extends StatelessWidget {
  final Product model;

  const _Items({required this.model});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 240,
      width: 176,
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: AppColors.scaffoldBg,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 8, offset: Offset(0, 3)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(4),
                  bottom: Radius.circular(4),
                ),
                child: Image.asset(
                  model.img,
                  height: 169,
                  width: 161,
                  fit: BoxFit.cover,
                ),
              ),
              Positioned(
                right: 6,
                top: 6,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Container(
                      height: 32,
                      width: 32,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: IconButton(
                        onPressed: () {
                          context.read<CartCubit>().addItem(
                            CartItem(
                              id: model.id,
                              name: model.title,
                              image: model.img,
                              price: model.price,
                            ),
                          );
                          ScaffoldMessenger.of(context)
                            ..hideCurrentSnackBar()
                            ..showSnackBar(
                              SnackBar(
                                content: Text('${model.title} added to cart'),
                                duration: const Duration(seconds: 1),
                              ),
                            );
                        },
                        icon: SvgPicture.asset("assets/icons/my_cart.svg"),
                      ),
                    ),
                    Positioned(
                      top: -4,
                      right: -4,
                      child: BlocBuilder<CartCubit, CartState>(
                        builder: (context, state) {
                          if (state.totalCount == 0) {
                            return const SizedBox.shrink();
                          }
                          return Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 4,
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
                                fontSize: 9,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 3),
          Text(
            model.title,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppColors.navy,
            ),
          ),
          SizedBox(height: 3),
          Text(
            "\$44.99",
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: AppColors.priceText,
            ),
          ),
        ],
      ),
    );
  }
}