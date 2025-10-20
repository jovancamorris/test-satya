import 'package:flutter_satya_test_code/domain/entities/category_entity.dart';
import 'package:flutter_satya_test_code/domain/entities/product_entity.dart';

abstract class CategoryRepository {
  Future<List<CategoryEntity>> getCategoryList();
  Future<List<ProductEntity>> getProductByCategory(String categoryId);
}
