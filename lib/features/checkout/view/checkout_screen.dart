import 'package:cosmetics_1/core/design/app_colors.dart';
import 'package:cosmetics_1/core/utils/helper_methods.dart';
import 'package:cosmetics_1/core/widgets/app_back_button.dart';
import 'package:cosmetics_1/core/widgets/app_button.dart';
import 'package:cosmetics_1/features/cart/viewmodel/cart_cubit.dart';
import 'package:cosmetics_1/features/cart/viewmodel/cart_state.dart';
import 'package:cosmetics_1/features/checkout/checkout_constants.dart';
import 'package:cosmetics_1/features/checkout/view/checkout_cards.dart';
import 'package:cosmetics_1/features/main_shell/view/home_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final _voucherController = TextEditingController();

  @override
  void dispose() {
    _voucherController.dispose();
    super.dispose();
  }

  void _onApplyVoucher() {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(
          content: Text('Voucher not available yet'),
          duration: Duration(seconds: 2),
        ),
      );
  }

  void _showOrderSuccessDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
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
                const SizedBox(height: 24),
                const Text(
                  'Order Placed!',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppColors.navy,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Your order has been placed\nsuccessfully.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    height: 1.5,
                    color: AppColors.hintText,
                  ),
                ),
                const SizedBox(height: 24),
                AppButton(
                  text: 'Back to home',
                  height: 56,
                  onPressed: () {
                    context.read<CartCubit>().clearCart();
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      body: SafeArea(
        child: Column(
          children: [
            const Padding(
              padding: EdgeInsets.fromLTRB(13, 16, 13, 16),
              child: Row(
                children: [
                  AppBackButton(),
                  Expanded(
                    child: Text(
                      'Checkout',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: AppColors.navy,
                      ),
                    ),
                  ),
                  SizedBox(width: 30.41),
                ],
              ),
            ),
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: AppColors.checkoutSurface,
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(40),
                  ),
                ),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Delivery to',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: AppColors.navy,
                        ),
                      ),
                      const SizedBox(height: 14),
                      const DeliveryAddressCard(),
                      const SizedBox(height: 24),
                      const Text(
                        'Payment Method',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: AppColors.navy,
                        ),
                      ),
                      const SizedBox(height: 14),
                      const PaymentMethodCard(),
                      const SizedBox(height: 16),
                      VoucherInputCard(
                        controller: _voucherController,
                        onApply: _onApplyVoucher,
                      ),
                      const SizedBox(height: 24),
                      const DashedDivider(),
                      const SizedBox(height: 20),
                      const Text(
                        '- REVIEW PAYMENT',
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.navy,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'PAYMENT SUMMARY',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w400,
                          color: AppColors.navy,
                        ),
                      ),
                      const SizedBox(height: 18),
                      BlocBuilder<CartCubit, CartState>(
                        builder: (context, state) {
                          final isEmpty = state.items.isEmpty;
                          final subtotal = state.totalPrice;
                          final shipping =
                              isEmpty ? 0.0 : CheckoutConstants.shippingFees;
                          final vat =
                              subtotal * CheckoutConstants.vatRate;
                          final total = subtotal + shipping + vat;

                          return Column(
                            children: [
                              _SummaryRow(
                                label: 'Subtotal',
                                value: 'EGP ${subtotal.toStringAsFixed(2)}',
                              ),
                              const SizedBox(height: 10),
                              _SummaryRow(
                                label: 'SHIPPING FEES',
                                value: 'EGP ${shipping.toStringAsFixed(2)}',
                              ),
                              const SizedBox(height: 14),
                              const Divider(
                                color: AppColors.checkoutBorder,
                                thickness: 1,
                              ),
                              const SizedBox(height: 14),
                              _SummaryRow(
                                label: 'TOTAL + VAT',
                                value: 'EGP ${total.toStringAsFixed(2)}',
                                isBold: true,
                              ),
                              const SizedBox(height: 28),
                              Center(
                                child: SizedBox(
                                  width: 268,
                                  height: 60,
                                  child: ElevatedButton.icon(
                                    onPressed: isEmpty
                                        ? null
                                        : () =>
                                            _showOrderSuccessDialog(context),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: AppColors.primaryPink,
                                      disabledBackgroundColor: AppColors
                                          .primaryPink
                                          .withValues(alpha: 0.45),
                                      foregroundColor: Colors.white,
                                      elevation: 0,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(60),
                                      ),
                                    ),
                                    icon: const Icon(
                                      Icons.shopping_cart_checkout,
                                      size: 20,
                                    ),
                                    label: const Text(
                                      'ORDER',
                                      style: TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isBold;

  const _SummaryRow({
    required this.label,
    required this.value,
    this.isBold = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Flexible(
          child: Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: isBold ? FontWeight.bold : FontWeight.w500,
              color: AppColors.navy,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          value,
          style: TextStyle(
            fontSize: 12,
            fontWeight: isBold ? FontWeight.bold : FontWeight.w500,
            color: AppColors.navy,
          ),
        ),
      ],
    );
  }
}
