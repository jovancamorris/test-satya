import 'package:bloc/bloc.dart';
import 'package:flutter_satya_test_code/domain/usecase/get_product_list_usecase.dart';
import 'package:flutter_satya_test_code/presentation/bloc/product_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class ProductCubit extends Cubit<ProductState> {
  final GetProductListUseCase getProductListUseCase;

  ProductCubit(this.getProductListUseCase) : super(ProductInitial());

  Future<void> getProductList() async {
    emit(ProductLoading());
    try {
      final response = await getProductListUseCase.execute();
      if (response.status) {
        emit(ProductSuccess(response.data));
      } else {
        emit(ProductError(response.message));
      }
    } catch (e) {
      emit(ProductError(e.toString()));
    }
  }
}
