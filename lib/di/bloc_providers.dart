import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_satya_test_code/di/injection.dart';
import 'package:flutter_satya_test_code/presentation/bloc/product_cubit.dart';
import 'package:flutter_satya_test_code/presentation/bloc/category_cubit.dart';
import 'package:flutter_satya_test_code/presentation/bloc/product_detail_cubit.dart';

List<BlocProvider> buildBlocProviders() {
  return [
    BlocProvider(create: (_) => getIt<ProductCubit>()),
    BlocProvider(create: (_) => getIt<CategoryCubit>()),
    BlocProvider(create: (_) => getIt<ProductDetailCubit>()),
  ];
}
