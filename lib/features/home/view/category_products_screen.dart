import 'package:cosmetics_1/core/design/app_colors.dart';
import 'package:cosmetics_1/core/widgets/app_back_button.dart';
import 'package:cosmetics_1/features/home/data/models/category_model.dart';
import 'package:cosmetics_1/features/home/viewmodel/home_cubit.dart';
import 'package:cosmetics_1/features/home/viewmodel/home_state.dart';
import 'package:cosmetics_1/features/home/view/product_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

class CategoryProductsScreen extends StatefulWidget {
  final CategoryModel category;

  const CategoryProductsScreen({super.key, required this.category});

  @override
  State<CategoryProductsScreen> createState() => _CategoryProductsScreenState();
}

class _CategoryProductsScreenState extends State<CategoryProductsScreen> {
  final _searchController = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(13),
          child: Column(
            children: [
              Row(
                children: [
                  const AppBackButton(),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      widget.category.titleEn,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: AppColors.navy,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _searchController,
                cursorColor: AppColors.navy,
                onChanged: (value) {
                  setState(() {
                    _query = value.trim().toLowerCase();
                  });
                },
                decoration: InputDecoration(
                  hintText: 'Search',
                  hintStyle: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: AppColors.hintText,
                  ),
                  suffixIcon: IconButton(
                    onPressed: () {},
                    icon: SvgPicture.asset(
                      'assets/icons/search-icon.svg',
                      fit: BoxFit.scaleDown,
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25),
                    borderSide: const BorderSide(color: AppColors.searchBorder),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: const BorderSide(color: AppColors.searchBorder),
                    borderRadius: BorderRadius.circular(25),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: BlocBuilder<HomeCubit, HomeState>(
                  builder: (context, state) {
                    if (state is! HomeLoaded) {
                      return const Center(
                        child: CircularProgressIndicator(
                          color: AppColors.primaryPink,
                        ),
                      );
                    }

                    final products = state.products.where((p) {
                      final matchesCategory =
                          p.categoryId == widget.category.id;
                      final matchesQuery = _query.isEmpty ||
                          p.nameEn.toLowerCase().contains(_query);
                      return matchesCategory && matchesQuery;
                    }).toList();

                    if (products.isEmpty) {
                      return const Center(
                        child: Text(
                          'No products found in this category',
                          style: TextStyle(
                            fontSize: 14,
                            color: AppColors.hintText,
                          ),
                        ),
                      );
                    }

                    return CustomScrollView(
                      slivers: [
                        SliverGrid(
                          delegate: SliverChildBuilderDelegate(
                            (context, index) =>
                                ProductCard(product: products[index]),
                            childCount: products.length,
                          ),
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 15,
                            mainAxisSpacing: 15,
                            childAspectRatio: 0.68,
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
