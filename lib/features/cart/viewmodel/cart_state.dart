import 'package:cosmetics_1/features/cart/data/models/cart_item.dart';
import 'package:equatable/equatable.dart';

class CartState extends Equatable {
  final List<CartItem> items;

  const CartState({this.items = const []});

  double get totalPrice => items.fold(
        0,
        (sum, item) => sum + (item.price * item.quantity),
      );

  int get totalCount => items.fold(
        0,
        (sum, item) => sum + item.quantity,
      );

  @override
  List<Object?> get props => [items];
}
