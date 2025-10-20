import 'package:flutter_satya_test_code/domain/entities/product_entity.dart';
import 'package:flutter_satya_test_code/domain/repository/category_repository.dart';

class GetProductByCategoryUseCase {
  final CategoryRepository repository;
  GetProductByCategoryUseCase(this.repository);

  Future<List<ProductEntity>> execute(String categoryId) {
    return repository.getProductByCategory(categoryId);
  }
}
