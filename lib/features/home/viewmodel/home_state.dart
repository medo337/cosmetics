import 'package:cosmetics_1/features/home/data/models/category_model.dart';
import 'package:cosmetics_1/features/home/data/models/product.dart';
import 'package:cosmetics_1/features/home/data/models/slider_model.dart';
import 'package:equatable/equatable.dart';

sealed class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object?> get props => [];
}

class HomeInitial extends HomeState {
  const HomeInitial();
}

class HomeLoading extends HomeState {
  const HomeLoading();
}

class HomeLoaded extends HomeState {
  final List<SliderModel> sliders;
  final List<CategoryModel> categories;
  final List<Product> products;

  const HomeLoaded({
    required this.sliders,
    required this.categories,
    required this.products,
  });

  @override
  List<Object?> get props => [sliders, categories, products];
}

class HomeError extends HomeState {
  final String message;

  const HomeError(this.message);

  @override
  List<Object?> get props => [message];
}
