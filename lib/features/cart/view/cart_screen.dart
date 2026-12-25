import 'package:cosmetics_1/core/design/app_colors.dart';
import 'package:cosmetics_1/core/utils/helper_methods.dart';
import 'package:cosmetics_1/features/cart/viewmodel/cart_cubit.dart';
import 'package:cosmetics_1/features/cart/viewmodel/cart_state.dart';
import 'package:cosmetics_1/features/cart/view/cart_item_widget.dart';
import 'package:cosmetics_1/features/checkout/view/checkout_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),
              Row(
                children: [
                  const SizedBox(width: 40),
                  const Expanded(
                    child: Text(
                      'My Cart',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: AppColors.navy,
                      ),
                    ),
                  ),
                  BlocBuilder<CartCubit, CartState>(
                    builder: (context, state) {
                      final isEmpty = state.items.isEmpty;
                      return IconButton(
                        onPressed: isEmpty
                            ? null
                            : () {
                                goTo(
                                  page: const CheckoutScreen(),
                                  keepHistory: true,
                                );
                              },
                        icon: Icon(
                          Icons.shopping_cart_checkout,
                          color: isEmpty
                              ? AppColors.hintText
                              : AppColors.primaryPink,
                          size: 24,
                        ),
                      );
                    },
                  ),
                ],
              ),
              const SizedBox(height: 12),
              BlocBuilder<CartCubit, CartState>(
                builder: (context, state) {
                  return Text(
                    'You have ${state.items.length} products in your cart',
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.navy.withValues(alpha: 0.55),
                    ),
                  );
                },
              ),
              const SizedBox(height: 8),
              Expanded(
                child: BlocBuilder<CartCubit, CartState>(
                  builder: (context, state) {
                    if (state.items.isEmpty) {
                      return Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.shopping_cart_outlined,
                              size: 64,
                              color: AppColors.hintText,
                            ),
                            const SizedBox(height: 12),
                            const Text(
                              'Your cart is empty',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: AppColors.navy,
                              ),
                            ),
                            const SizedBox(height: 4),
                            const Text(
                              'Add products to see them here',
                              style: TextStyle(
                                fontSize: 12,
                                color: AppColors.hintText,
                              ),
                            ),
                          ],
                        ),
                      );
                    }

                    return ListView.separated(
                      padding: const EdgeInsets.only(bottom: 12),
                      itemCount: state.items.length,
                      separatorBuilder: (context, index) => const Divider(
                        color: AppColors.divider,
                        height: 1,
                      ),
                      itemBuilder: (context, index) {
                        return CartItemWidget(item: state.items[index]);
                      },
                    );
                  },
                ),
              ),
              BlocBuilder<CartCubit, CartState>(
                builder: (context, state) {
                  if (state.items.isEmpty) {
                    return const SizedBox(height: 80);
                  }
                  return Padding(
                    padding: const EdgeInsets.only(top: 8, bottom: 88),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Total',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: AppColors.navy,
                          ),
                        ),
                        Text(
                          '${state.totalPrice.toStringAsFixed(0)} EGP',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primaryPink,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
