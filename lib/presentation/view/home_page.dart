import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_satya_test_code/di/injection.dart';
import 'package:flutter_satya_test_code/presentation/bloc/product_cubit.dart';
import 'package:flutter_satya_test_code/presentation/bloc/product_state.dart';
import 'package:flutter_satya_test_code/presentation/view/category_page.dart';
import 'package:flutter_satya_test_code/utils/component/item_product.dart';
import 'package:flutter_satya_test_code/utils/component/layout_error.dart';
import 'package:flutter_satya_test_code/utils/router/app_router.gr.dart';
import 'package:flutter_satya_test_code/presentation/bloc/category_cubit.dart';


@RoutePage()
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<StatefulWidget> createState() => _HomePage();
}

class _HomePage extends State<HomePage> {
  final _cubit = getIt<ProductCubit>();
  ProductSuccess? _lastSuccess;

  @override
  void initState() {
    super.initState();
    _onRefresh();
  }

  Future<void> _onRefresh() async {
    _cubit.getProductList();
  }

  @override
  void dispose() {
    _cubit.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _cubit,
      child: Scaffold(
        appBar: AppBar(
          title: Text("Satya Test Code"),
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(1),
            child: Container(color: Colors.grey.shade300, height: 1),
          ),
        ),
        body: SafeArea(
          child: RefreshIndicator(
            onRefresh: _onRefresh,
            child: BlocConsumer<ProductCubit, ProductState>(
              listener: (context, state) {
                if (state is ProductSuccess) {
                  setState(() {
                    _lastSuccess = state;
                  });
                }
              },
              builder: (context, state) {
                if ((state is ProductInitial || state is ProductLoading) &&
                    _lastSuccess == null) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (state is ProductError && _lastSuccess == null) {
                  return LayoutError(
                    message: state.message,
                    onRefresh: _onRefresh,
                  );
                }

                final s = (state is ProductSuccess) ? state : _lastSuccess!;

                return SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  child: Padding(
                    padding: EdgeInsets.all(8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: EdgeInsets.symmetric(
                            vertical: 8,
                            horizontal: 16,
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Welcome, ",
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        color: Colors.black54,
                                      ),
                                    ),
                                    Text(
                                      "Ahmad Faishal Albadri",
                                      maxLines: 1,
                                      style: TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              const SizedBox(width: 8),

                              ElevatedButton(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => BlocProvider(
                                        create: (_) => getIt<CategoryCubit>(),
                                        child: const CategoryPage(),
                                      ),
                                    ),
                                  );
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.blueAccent,
                                  foregroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                                child: const Text("Categoryyy"),
                              ),

                            ],
                          ),
                        ),

                        for (final n in s.product)
                          ItemProduct(
                            data: n,
                            onTap: () {
                              context.pushRoute(
                                ProductDetailRoute(productID: n.id),
                              );
                            },
                          ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
