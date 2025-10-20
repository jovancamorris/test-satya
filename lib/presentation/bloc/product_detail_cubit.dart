import 'package:bloc/bloc.dart';
import 'package:flutter_satya_test_code/domain/usecase/get_product_detail_usecase.dart';
import 'package:flutter_satya_test_code/presentation/bloc/product_detail_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class ProductDetailCubit extends Cubit<ProductDetailState> {
  final GetProductDetailUseCase getProductDetailUseCase;

  ProductDetailCubit(this.getProductDetailUseCase)
    : super(ProductDetailInitial());

  void getProductDetail(String productID) async {
    emit(ProductDetailLoading());
    try {
      final response = await getProductDetailUseCase.execute(productID);
      if (response.status) {
        final data = response.data;
        emit(
          ProductDetailSuccess(
            data.product,
            data.productImage,
            data.productVariant,
          ),
        );
      } else {
        emit(ProductDetailError(response.message));
      }
    } catch (e) {
      emit(ProductDetailError(e.toString()));
    }
  }
}
