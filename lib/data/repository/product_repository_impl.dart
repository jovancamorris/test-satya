import 'package:flutter_satya_test_code/data/remote/remote.dart';
import 'package:flutter_satya_test_code/domain/entities/product_entity.dart';
import 'package:flutter_satya_test_code/domain/repository/product_repository.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: ProductRepository)
class ProductRepositoryImpl implements ProductRepository {
  final Remote remote;
  ProductRepositoryImpl(this.remote);

  @override
  Future<ProductListResponseEntity> getListProduct() async {
    final response = await remote.getProductList();
    return response.toEntity();
  }

  @override
  Future<ProductDetailResponseEntity> getDetailProduct(String productID) async {
    final response = await remote.getProductDetail(productID);
    return response.toEntity();
  }
}
