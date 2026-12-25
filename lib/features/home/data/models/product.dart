import 'package:equatable/equatable.dart';

class Product extends Equatable {
  final int id;
  final String nameEn;
  final String nameAr;
  final String descriptionEn;
  final String descriptionAr;
  final double price;
  final int stock;
  final String imageUrl;
  final int categoryId;

  const Product({
    required this.id,
    required this.nameEn,
    required this.nameAr,
    required this.descriptionEn,
    required this.descriptionAr,
    required this.price,
    required this.stock,
    required this.imageUrl,
    required this.categoryId,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: (json['id'] as num).toInt(),
      nameEn: (json['name_en'] ?? '').toString().trim(),
      nameAr: (json['name_ar'] ?? '').toString().trim(),
      descriptionEn: (json['description_en'] ?? '').toString().trim(),
      descriptionAr: (json['description_ar'] ?? '').toString().trim(),
      price: (json['price'] as num).toDouble(),
      stock: (json['stock'] as num).toInt(),
      imageUrl: (json['image_url'] ?? '').toString().trim(),
      categoryId: (json['category_id'] as num).toInt(),
    );
  }

  @override
  List<Object?> get props => [
        id,
        nameEn,
        nameAr,
        descriptionEn,
        descriptionAr,
        price,
        stock,
        imageUrl,
        categoryId,
      ];
}
