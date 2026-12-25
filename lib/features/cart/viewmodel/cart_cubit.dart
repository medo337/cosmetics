import 'package:cosmetics_1/features/cart/data/models/cart_item.dart';
import 'package:cosmetics_1/features/cart/viewmodel/cart_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CartCubit extends Cubit<CartState> {
  CartCubit() : super(const CartState());

  void addItem(CartItem item) {
    if (item.stock <= 0) return;

    final index = state.items.indexWhere((e) => e.id == item.id);
    if (index != -1) {
      increaseQuantity(item.id);
    } else {
      emit(CartState(items: [...state.items, item]));
    }
  }

  void removeItem(int id) {
    emit(
      CartState(
        items: state.items.where((item) => item.id != id).toList(),
      ),
    );
  }

  void increaseQuantity(int id) {
    emit(
      CartState(
        items: state.items
            .map(
              (item) => item.id == id && item.quantity < item.stock
                  ? item.copyWith(quantity: item.quantity + 1)
                  : item,
            )
            .toList(),
      ),
    );
  }

  void decreaseQuantity(int id) {
    emit(
      CartState(
        items: state.items
            .map(
              (item) => item.id == id && item.quantity > 1
                  ? item.copyWith(quantity: item.quantity - 1)
                  : item,
            )
            .toList(),
      ),
    );
  }

  void clearCart() {
    emit(const CartState(items: []));
  }
}
