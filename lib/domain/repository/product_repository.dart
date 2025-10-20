import 'package:flutter_satya_test_code/domain/entities/product_entity.dart';

abstract class ProductRepository {
  Future<ProductListResponseEntity> getListProduct();
  Future<ProductDetailResponseEntity> getDetailProduct(String productID);
}
