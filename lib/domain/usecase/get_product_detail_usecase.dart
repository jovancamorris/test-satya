import 'package:flutter_satya_test_code/domain/entities/product_entity.dart';
import 'package:flutter_satya_test_code/domain/repository/product_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetProductDetailUseCase {
  final ProductRepository _repo;
  GetProductDetailUseCase(this._repo);

  Future<ProductDetailResponseEntity> execute(String productID) =>
      _repo.getDetailProduct(productID);
}
