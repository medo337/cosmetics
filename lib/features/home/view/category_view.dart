import 'package:cached_network_image/cached_network_image.dart';
import 'package:cosmetics_1/core/design/app_colors.dart';
import 'package:cosmetics_1/core/utils/helper_methods.dart';
import 'package:cosmetics_1/core/widgets/app_button.dart';
import 'package:cosmetics_1/features/home/data/models/category_model.dart';
import 'package:cosmetics_1/features/home/viewmodel/home_cubit.dart';
import 'package:cosmetics_1/features/home/viewmodel/home_state.dart';
import 'package:cosmetics_1/features/home/view/category_products_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

class CategoryView extends StatefulWidget {
  const CategoryView({super.key});

  @override
  State<CategoryView> createState() => _CategoriesViewState();
}

class _CategoriesViewState extends State<CategoryView> {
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
      appBar: AppBar(
        toolbarHeight: 150,
        backgroundColor: AppColors.scaffoldBg,
        surfaceTintColor: Colors.transparent,
        title: Column(
          children: [
            const Text(
              'Categories',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: AppColors.navy,
              ),
            ),
            const SizedBox(height: 24),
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
          ],
        ),
      ),
      body: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          if (state is HomeLoading || state is HomeInitial) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.primaryPink),
            );
          }

          if (state is HomeError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      state.message,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 14,
                        color: AppColors.navy,
                      ),
                    ),
                    const SizedBox(height: 16),
                    AppButton(
                      text: 'Retry',
                      width: 180,
                      height: 48,
                      onPressed: () {
                        context.read<HomeCubit>().loadHomeData();
                      },
                    ),
                  ],
                ),
              ),
            );
          }

          final loaded = state as HomeLoaded;
          final categories = _query.isEmpty
              ? loaded.categories
              : loaded.categories
                  .where((c) => c.titleEn.toLowerCase().contains(_query))
                  .toList();

          if (categories.isEmpty) {
            return const Center(
              child: Text(
                'No categories found',
                style: TextStyle(fontSize: 14, color: AppColors.hintText),
              ),
            );
          }

          return RefreshIndicator(
            color: AppColors.primaryPink,
            onRefresh: () => context.read<HomeCubit>().loadHomeData(),
            child: ListView.separated(
              padding: const EdgeInsets.only(bottom: 90),
              itemBuilder: (context, index) =>
                  _CategoryItem(category: categories[index]),
              separatorBuilder: (context, index) => const SizedBox(height: 0),
              itemCount: categories.length,
            ),
          );
        },
      ),
    );
  }
}

class _CategoryItem extends StatelessWidget {
  final CategoryModel category;

  const _CategoryItem({required this.category});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 20),
        ListTile(
          onTap: () {
            goTo(
              page: CategoryProductsScreen(category: category),
              keepHistory: true,
            );
          },
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          leading: ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: Container(
              height: 69,
              width: 64,
              color: Colors.white,
              child: CachedNetworkImage(
                imageUrl: category.imageUrl,
                height: 69,
                width: 64,
                fit: BoxFit.cover,
                placeholder: (_, _) => const Center(
                  child: SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: AppColors.primaryPink,
                    ),
                  ),
                ),
                errorWidget: (_, _, _) => const Center(
                  child: Icon(
                    Icons.broken_image_outlined,
                    color: AppColors.hintText,
                  ),
                ),
              ),
            ),
          ),
          title: Text(
            category.titleEn,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 14,
              color: AppColors.navy,
            ),
          ),
          trailing: SvgPicture.asset('assets/icons/forward.svg'),
        ),
        const SizedBox(height: 31),
        const Divider(color: AppColors.divider),
      ],
    );
  }
}
