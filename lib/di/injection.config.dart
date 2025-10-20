// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:flutter_satya_test_code/data/remote/remote.dart' as _i702;
import 'package:flutter_satya_test_code/data/repository/category_repository_impl.dart'
    as _i247;
import 'package:flutter_satya_test_code/data/repository/product_repository_impl.dart'
    as _i203;
import 'package:flutter_satya_test_code/di/module.dart' as _i40;
import 'package:flutter_satya_test_code/domain/repository/category_repository.dart'
    as _i65;
import 'package:flutter_satya_test_code/domain/repository/product_repository.dart'
    as _i816;
import 'package:flutter_satya_test_code/domain/usecase/get_category_list_usecase.dart'
    as _i151;
import 'package:flutter_satya_test_code/domain/usecase/get_product_detail_usecase.dart'
    as _i345;
import 'package:flutter_satya_test_code/domain/usecase/get_product_list_usecase.dart'
    as _i1020;
import 'package:flutter_satya_test_code/presentation/bloc/category_cubit.dart'
    as _i271;
import 'package:flutter_satya_test_code/presentation/bloc/product_cubit.dart'
    as _i691;
import 'package:flutter_satya_test_code/presentation/bloc/product_detail_cubit.dart'
    as _i405;
import 'package:flutter_satya_test_code/utils/router/app_router.dart' as _i1013;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final registerModule = _$RegisterModule();
    gh.lazySingleton<_i361.Dio>(() => registerModule.dio);
    gh.lazySingleton<_i1013.AppRouter>(() => registerModule.appRouter());
    gh.lazySingleton<_i702.Remote>(() => _i702.Remote.new(gh<_i361.Dio>()));
    gh.factory<_i271.CategoryCubit>(
      () => _i271.CategoryCubit(gh<_i151.GetCategoryListUseCase>()),
    );
    gh.lazySingleton<_i816.ProductRepository>(
      () => _i203.ProductRepositoryImpl(gh<_i702.Remote>()),
    );
    gh.lazySingleton<_i65.CategoryRepository>(
      () => _i247.CategoryRepositoryImpl(gh<_i702.Remote>()),
    );
    gh.factory<_i345.GetProductDetailUseCase>(
      () => _i345.GetProductDetailUseCase(gh<_i816.ProductRepository>()),
    );
    gh.factory<_i1020.GetProductListUseCase>(
      () => _i1020.GetProductListUseCase(gh<_i816.ProductRepository>()),
    );
    gh.factory<_i405.ProductDetailCubit>(
      () => _i405.ProductDetailCubit(gh<_i345.GetProductDetailUseCase>()),
    );
    gh.factory<_i691.ProductCubit>(
      () => _i691.ProductCubit(gh<_i1020.GetProductListUseCase>()),
    );
    return this;
  }
}

class _$RegisterModule extends _i40.RegisterModule {}
