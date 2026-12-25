import 'package:cosmetics_1/core/design/app_colors.dart';
import 'package:cosmetics_1/core/widgets/app_button.dart';
import 'package:cosmetics_1/features/home/viewmodel/home_cubit.dart';
import 'package:cosmetics_1/features/home/viewmodel/home_state.dart';
import 'package:cosmetics_1/features/home/view/product_card.dart';
import 'package:cosmetics_1/features/home/view/sliders_banner.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomePage> {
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
        child: BlocBuilder<HomeCubit, HomeState>(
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
            final filteredProducts = _query.isEmpty
                ? loaded.products
                : loaded.products
                    .where(
                      (p) => p.nameEn.toLowerCase().contains(_query),
                    )
                    .toList();

            // Temporary split until the API provides top-rated/most-ordered flags.
            final topRated = filteredProducts.take(4).toList();
            final mostOrdered = filteredProducts.skip(4).toList();

            return RefreshIndicator(
              color: AppColors.primaryPink,
              onRefresh: () => context.read<HomeCubit>().loadHomeData(),
              child: CustomScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                slivers: [
                  SliverPadding(
                    padding: const EdgeInsets.fromLTRB(13, 13, 13, 0),
                    sliver: SliverToBoxAdapter(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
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
                                borderSide: const BorderSide(
                                  color: AppColors.searchBorder,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderSide: const BorderSide(
                                  color: AppColors.searchBorder,
                                ),
                                borderRadius: BorderRadius.circular(25),
                              ),
                            ),
                          ),
                          const SizedBox(height: 13),
                          if (_query.isEmpty) ...[
                            SlidersBanner(sliders: loaded.sliders),
                            const SizedBox(height: 26),
                          ],
                          if (filteredProducts.isEmpty)
                            const Padding(
                              padding: EdgeInsets.symmetric(vertical: 48),
                              child: Center(
                                child: Text(
                                  'No products match your search',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: AppColors.hintText,
                                  ),
                                ),
                              ),
                            )
                          else ...[
                            const Text(
                              'Top rated products',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: AppColors.navy,
                              ),
                            ),
                            const SizedBox(height: 14),
                          ],
                        ],
                      ),
                    ),
                  ),
                  if (topRated.isNotEmpty)
                    SliverPadding(
                      padding: const EdgeInsets.symmetric(horizontal: 13),
                      sliver: SliverGrid(
                        delegate: SliverChildBuilderDelegate(
                          (context, index) =>
                              ProductCard(product: topRated[index]),
                          childCount: topRated.length,
                        ),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 15,
                          mainAxisSpacing: 15,
                          childAspectRatio: 0.68,
                        ),
                      ),
                    ),
                  if (mostOrdered.isNotEmpty) ...[
                    const SliverPadding(
                      padding: EdgeInsets.fromLTRB(13, 32, 13, 16),
                      sliver: SliverToBoxAdapter(
                        child: Text(
                          'Most ordered Products',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: AppColors.navy,
                          ),
                        ),
                      ),
                    ),
                    SliverPadding(
                      padding: const EdgeInsets.symmetric(horizontal: 13),
                      sliver: SliverGrid(
                        delegate: SliverChildBuilderDelegate(
                          (context, index) =>
                              ProductCard(product: mostOrdered[index]),
                          childCount: mostOrdered.length,
                        ),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 15,
                          mainAxisSpacing: 15,
                          childAspectRatio: 0.68,
                        ),
                      ),
                    ),
                  ],
                  const SliverToBoxAdapter(
                    child: SizedBox(height: 88),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
