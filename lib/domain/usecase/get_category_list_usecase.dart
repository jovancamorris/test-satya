import 'package:flutter_satya_test_code/domain/entities/category_entity.dart';
import 'package:flutter_satya_test_code/domain/repository/category_repository.dart';

class GetCategoryListUseCase {
  final CategoryRepository repository;
  GetCategoryListUseCase(this.repository);

  Future<List<CategoryEntity>> execute() {
    return repository.getCategoryList();
  }
}
