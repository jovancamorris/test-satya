import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_satya_test_code/presentation/bloc/category_cubit.dart';
import 'package:flutter_satya_test_code/presentation/bloc/category_state.dart';
import 'package:flutter_satya_test_code/presentation/view/product_by_category_page.dart';
import 'package:flutter_satya_test_code/utils/component/layout_error.dart';

class CategoryPage extends StatefulWidget {
  const CategoryPage({Key? key}) : super(key: key);

  @override
  State<CategoryPage> createState() => _CategoryPageState();
}

class _CategoryPageState extends State<CategoryPage> {
  late CategoryCubit cubit;

  @override
  void initState() {
    super.initState();
    cubit = context.read<CategoryCubit>();
    cubit.getCategories();
  }

  Future<void> _refresh() async {
    await cubit.getCategories();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Category')),
      body: BlocBuilder<CategoryCubit, CategoryState>(
        builder: (context, state) {
          if (state is CategoryLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is CategoryError) {
            return LayoutError(
              message: state.message,
              onRefresh: () => cubit.getCategories(),
            );
          }
          if (state is CategorySuccess) {
            final categories = state.categories;
            if (categories.isEmpty) {
              return Center(child: Text('No categories found'));
            }
            return RefreshIndicator(
              onRefresh: _refresh,
              child: ListView.builder(
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  final c = categories[index];
                  return ListTile(
                    title: Text(c.name),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ProductByCategoryPage(categoryId: c.id, categoryName: c.name),
                        ),
                      );
                    },
                  );
                },
              ),
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}
