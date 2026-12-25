import 'package:cosmetics_1/core/network/api_client.dart';
import 'package:cosmetics_1/core/network/api_constants.dart';
import 'package:cosmetics_1/features/home/data/models/category_model.dart';
import 'package:cosmetics_1/features/home/data/models/product.dart';
import 'package:cosmetics_1/features/home/data/models/slider_model.dart';

class HomeRepository {
  final ApiClient _apiClient;

  HomeRepository({ApiClient? apiClient})
      : _apiClient = apiClient ?? ApiClient();

  Future<List<SliderModel>> getSliders() async {
    try {
      final response = await _apiClient.dio.get(ApiConstants.slidersEndpoint);
      final list = response.data as List;
      return list
          .map((e) => SliderModel.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList();
    } catch (e) {
      throw ApiClient.parseError(e);
    }
  }

  Future<List<CategoryModel>> getCategories() async {
    try {
      final response = await _apiClient.dio.get(
        ApiConstants.categoriesEndpoint,
      );
      final list = response.data as List;
      return list
          .map(
            (e) => CategoryModel.fromJson(Map<String, dynamic>.from(e as Map)),
          )
          .toList();
    } catch (e) {
      throw ApiClient.parseError(e);
    }
  }

  Future<List<Product>> getProducts() async {
    try {
      final response = await _apiClient.dio.get(ApiConstants.productsEndpoint);
      final list = response.data as List;
      return list
          .map((e) => Product.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList();
    } catch (e) {
      throw ApiClient.parseError(e);
    }
  }
}
