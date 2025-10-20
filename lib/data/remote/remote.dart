import 'package:dio/dio.dart';
import 'package:flutter_satya_test_code/data/model/product_model.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

part 'remote.g.dart';

@lazySingleton
@RestApi()
abstract class Remote {
  @factoryMethod
  factory Remote(Dio dio) = _Remote;

  @GET('product')
  Future<ProductListResponseModel> getProductList();

  @GET('product/{id}')
  Future<ProductDetailResponseModel> getProductDetail(
    @Path("id") String productId,
  );
  @GET('category')
  Future<dynamic> getCategoryList();

  @GET('category/{id}')
  Future<ProductListResponseModel> getProductByCategory(
    @Path("id") String categoryId,
  );

}
