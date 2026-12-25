import 'package:cosmetics_1/core/network/api_exception.dart';
import 'package:cosmetics_1/features/home/data/models/category_model.dart';
import 'package:cosmetics_1/features/home/data/home_repository.dart';
import 'package:cosmetics_1/features/home/data/models/product.dart';
import 'package:cosmetics_1/features/home/data/models/slider_model.dart';
import 'package:cosmetics_1/features/home/viewmodel/home_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeCubit extends Cubit<HomeState> {
  final HomeRepository _repository;

  HomeCubit({HomeRepository? repository})
      : _repository = repository ?? HomeRepository(),
        super(const HomeInitial());

  Future<void> loadHomeData() async {
    emit(const HomeLoading());
    try {
      final results = await Future.wait([
        _repository.getSliders(),
        _repository.getCategories(),
        _repository.getProducts(),
      ]);

      emit(
        HomeLoaded(
          sliders: results[0] as List<SliderModel>,
          categories: results[1] as List<CategoryModel>,
          products: results[2] as List<Product>,
        ),
      );
    } on ApiException catch (e) {
      emit(HomeError(e.message));
    } catch (_) {
      emit(const HomeError('Failed to load data. Please try again.'));
    }
  }
}
