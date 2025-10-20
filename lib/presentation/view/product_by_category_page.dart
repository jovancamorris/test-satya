import 'package:flutter/material.dart';

class ProductByCategoryPage extends StatefulWidget {
  final String categoryId;
  final String categoryName;
  const ProductByCategoryPage({Key? key, required this.categoryId, required this.categoryName}) : super(key: key);

  @override
  State<ProductByCategoryPage> createState() => _ProductByCategoryPageState();
}

class _ProductByCategoryPageState extends State<ProductByCategoryPage> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.categoryName)),
      body: Center(child: Text('Product list for category ${widget.categoryName} will appear here.')),
    );
  }
}
