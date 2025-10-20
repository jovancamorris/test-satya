import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_satya_test_code/di/bloc_providers.dart';
import 'package:flutter_satya_test_code/di/injection.dart';
import 'package:flutter_satya_test_code/utils/router/app_router.dart';

class MyApp extends StatelessWidget {
  MyApp({super.key});

  final _appRouter = getIt<AppRouter>();

  @override
  Widget build(BuildContext context) {
    return withProviders(
      MaterialApp.router(
        debugShowCheckedModeBanner: false,
        title: 'Test Satya App',

        routerConfig: _appRouter.config(
          navigatorObservers: () => [AutoRouteObserver()],
        ),
      ),
    );
  }
}

Widget withProviders(Widget child) {
  final providers = buildBlocProviders();
  return providers.isEmpty
      ? child
      : MultiBlocProvider(providers: providers, child: child);
}
