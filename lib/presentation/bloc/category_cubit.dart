import 'package:bloc/bloc.dart';
import 'package:flutter_satya_test_code/domain/usecase/get_category_list_usecase.dart';
import 'package:flutter_satya_test_code/presentation/bloc/category_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class CategoryCubit extends Cubit<CategoryState> {
  final GetCategoryListUseCase useCase;
  CategoryCubit(this.useCase) : super(CategoryInitial());

  Future<void> getCategories() async {
    emit(CategoryLoading());
    try {
      final list = await useCase.execute();
      if (list.isEmpty) {
        emit(CategoryError("No categories found"));
      } else {
        emit(CategorySuccess(list));
      }
    } catch (e) {
      emit(CategoryError(e.toString()));
    }
  }
}
