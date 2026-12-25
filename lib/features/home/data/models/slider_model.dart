import 'package:equatable/equatable.dart';

class SliderModel extends Equatable {
  final int id;
  final String couponCode;
  final num discountPercent;
  final String descriptionTitle1En;
  final String descriptionTitle1Ar;
  final String descriptionTitle2En;
  final String descriptionTitle2Ar;
  final String imageUrl;

  const SliderModel({
    required this.id,
    required this.couponCode,
    required this.discountPercent,
    required this.descriptionTitle1En,
    required this.descriptionTitle1Ar,
    required this.descriptionTitle2En,
    required this.descriptionTitle2Ar,
    required this.imageUrl,
  });

  factory SliderModel.fromJson(Map<String, dynamic> json) {
    return SliderModel(
      id: (json['id'] as num).toInt(),
      couponCode: (json['coupon_code'] ?? '').toString().trim(),
      discountPercent: (json['discount_percent'] as num?) ?? 0,
      descriptionTitle1En:
          (json['description_title1_en'] ?? '').toString().trim(),
      descriptionTitle1Ar:
          (json['description_title1_ar'] ?? '').toString().trim(),
      descriptionTitle2En:
          (json['description_title2_en'] ?? '').toString().trim(),
      descriptionTitle2Ar:
          (json['description_title2_ar'] ?? '').toString().trim(),
      imageUrl: (json['image_url'] ?? '').toString().trim(),
    );
  }

  @override
  List<Object?> get props => [
        id,
        couponCode,
        discountPercent,
        descriptionTitle1En,
        descriptionTitle1Ar,
        descriptionTitle2En,
        descriptionTitle2Ar,
        imageUrl,
      ];
}
