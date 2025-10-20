import 'package:get_it/get_it.dart';
import 'package:flutter_satya_test_code/presentation/category/category_cubit.dart';
import 'package:flutter_satya_test_code/domain/usecase/get_category_usecase.dart';

final getIt = GetIt.instance;

Future<void> configureDependencies() async {
  getIt.registerFactory(() => CategoryCubit(getIt<GetCategoryUseCase>()));
  getIt.registerLazySingleton(() => GetCategoryUseCase(getIt()));
}
