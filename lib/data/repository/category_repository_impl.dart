import 'package:flutter_satya_test_code/data/remote/remote.dart';
import 'package:flutter_satya_test_code/domain/entities/category_entity.dart';
import 'package:flutter_satya_test_code/domain/entities/product_entity.dart';
import 'package:flutter_satya_test_code/domain/repository/category_repository.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: CategoryRepository)
class CategoryRepositoryImpl implements CategoryRepository {
  final Remote remote;
  CategoryRepositoryImpl(this.remote);

  @override
  Future<List<CategoryEntity>> getCategoryList() async {
    final response = await remote.getCategoryList();
    try {
      // Jika model ada .toEntity()
      return response.toEntity();
    } catch (_) {
      return [];
    }
  }

  @override
  Future<List<ProductEntity>> getProductByCategory(String categoryId) async {
    final response = await remote.getProductByCategory(categoryId);
    try {
      // Pastikan konversi ke List<ProductEntity>
      final products = response.data.cast<ProductEntity>();
      return products;
    } catch (e) {
      print("Error mapping products: $e");
      return [];
    }
  }
}
