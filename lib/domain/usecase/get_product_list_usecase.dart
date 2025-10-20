import 'package:flutter_satya_test_code/domain/entities/product_entity.dart';
import 'package:flutter_satya_test_code/domain/repository/product_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetProductListUseCase {
  final ProductRepository _repo;
  GetProductListUseCase(this._repo);

  Future<ProductListResponseEntity> execute() => _repo.getListProduct();
}
