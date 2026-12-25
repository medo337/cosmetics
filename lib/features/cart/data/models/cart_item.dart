import 'package:equatable/equatable.dart';

class CartItem extends Equatable {
  final int id;
  final String name;
  final String image;
  final double price;
  final int quantity;
  final int stock;

  const CartItem({
    required this.id,
    required this.name,
    required this.image,
    required this.price,
    required this.stock,
    this.quantity = 1,
  });

  CartItem copyWith({
    int? id,
    String? name,
    String? image,
    double? price,
    int? quantity,
    int? stock,
  }) {
    return CartItem(
      id: id ?? this.id,
      name: name ?? this.name,
      image: image ?? this.image,
      price: price ?? this.price,
      quantity: quantity ?? this.quantity,
      stock: stock ?? this.stock,
    );
  }

  @override
  List<Object?> get props => [id, name, image, price, quantity, stock];
}
