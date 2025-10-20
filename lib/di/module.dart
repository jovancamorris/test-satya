import 'package:dio/dio.dart';
import 'package:flutter_satya_test_code/utils/router/app_router.dart';
import 'package:injectable/injectable.dart';

@module
abstract class RegisterModule {
  @lazySingleton
  AppRouter appRouter() => AppRouter();

  @LazySingleton()
  Dio get dio {
    final options = BaseOptions(
      baseUrl: 'https://api-satyaloop.lynx-system.id/api/tester/',
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      contentType: Headers.formUrlEncodedContentType,
      responseType: ResponseType.json,
    );

    final dio = Dio(options);

    dio.interceptors.add(
      LogInterceptor(
        request: true,
        requestHeader: true,
        requestBody: true,
        responseHeader: true,
        responseBody: true,
        error: true,
      ),
    );

    return dio;
  }
}
