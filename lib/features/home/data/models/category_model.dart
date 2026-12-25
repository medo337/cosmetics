import 'package:equatable/equatable.dart';

class CategoryModel extends Equatable {
  final int id;
  final String titleEn;
  final String titleAr;
  final String imageUrl;

  const CategoryModel({
    required this.id,
    required this.titleEn,
    required this.titleAr,
    required this.imageUrl,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: (json['id'] as num).toInt(),
      titleEn: (json['title_en'] ?? '').toString().trim(),
      titleAr: (json['title_ar'] ?? '').toString().trim(),
      imageUrl: (json['image_url'] ?? '').toString().trim(),
    );
  }

  @override
  List<Object?> get props => [id, titleEn, titleAr, imageUrl];
}
