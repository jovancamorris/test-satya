import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_satya_test_code/di/injection.dart';
import 'package:flutter_satya_test_code/domain/entities/product_entity.dart';
import 'package:flutter_satya_test_code/presentation/bloc/product_detail_cubit.dart';
import 'package:flutter_satya_test_code/presentation/bloc/product_detail_state.dart';
import 'package:flutter_satya_test_code/utils/component/app_banner_slide.dart';
import 'package:flutter_satya_test_code/utils/component/item_product_variant.dart';
import 'package:flutter_satya_test_code/utils/component/layout_error.dart';
import 'package:flutter_satya_test_code/utils/helper/currency_helper.dart';

@RoutePage()
class ProductDetailPage extends StatefulWidget {
  final String productID;
  const ProductDetailPage({
    super.key,
    @PathParam('id') required this.productID,
  });

  @override
  State<StatefulWidget> createState() => _ProductDetailPage();
}

class _ProductDetailPage extends State<ProductDetailPage> {
  final _cubit = getIt<ProductDetailCubit>();
  ProductDetailSuccess? _lastSuccess;
  ProductVariantEntity? _selectedVariant;

  @override
  void initState() {
    super.initState();
    _onRefresh();
  }

  Future<void> _onRefresh() async {
    _cubit.getProductDetail(widget.productID);
  }

  @override
  void dispose() {
    _cubit.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.sizeOf(context).width;

    final selectedDisc = _selectedVariant?.disc ?? 0;
    final selectedPrice = _selectedVariant?.price ?? 0;
    final hasDiscount = selectedDisc > 0 && selectedDisc < 100;
    final discountPct = (selectedDisc.clamp(0, 100)) / 100.0;

    final int priceAfterDisc = hasDiscount
        ? (selectedPrice - (selectedPrice * discountPct)).round()
        : selectedPrice;

    final String priceNow = 'Rp${rupiah(priceAfterDisc)}';
    final String? priceOld = hasDiscount ? 'Rp${rupiah(selectedPrice)}' : null;

    final hasAnyDiscount =
        _lastSuccess?.productVariant.any((v) => v.disc > 0) ?? false;

    return BlocProvider.value(
      value: _cubit,
      child: Scaffold(
        appBar: AppBar(
          title: Text("Detail Product"),
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(1),
            child: Container(color: Colors.grey.shade300, height: 1),
          ),
        ),
        body: SafeArea(
          child: RefreshIndicator(
            onRefresh: _onRefresh,
            child: BlocConsumer<ProductDetailCubit, ProductDetailState>(
              listener: (context, state) {
                if (state is ProductDetailSuccess) {
                  if (_selectedVariant == null &&
                      state.productVariant.isNotEmpty) {
                    setState(
                      () => _selectedVariant = state.productVariant.first,
                    );
                  }
                  setState(() {
                    _lastSuccess = state;
                  });
                }
              },
              builder: (BuildContext context, ProductDetailState state) {
                if ((state is ProductDetailInitial ||
                        state is ProductDetailLoading) &&
                    _lastSuccess == null) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (state is ProductDetailError &&
                    _selectedVariant == null &&
                    _lastSuccess == null) {
                  return LayoutError(
                    message: state.message,
                    onRefresh: _onRefresh,
                  );
                }

                final s = (state is ProductDetailSuccess)
                    ? state
                    : _lastSuccess!;

                return SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppBannerSlider(
                        height: screenWidth,
                        activeDotColor: Colors.blueAccent,
                        dotColor: Colors.grey,
                        items: [
                          for (final b in s.productImage)
                            SliderBanner.network(b.name),
                        ],
                      ),

                      Container(
                        width: double.infinity,
                        color: Colors.white,
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                if (priceOld != null) ...[
                                  Text(
                                    priceNow,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    textAlign: TextAlign.left,
                                    style: const TextStyle(
                                      color: Colors.blueAccent,
                                      fontSize: 20,
                                      fontWeight: FontWeight.w900,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      priceOld,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        color: Colors.black54,
                                        fontSize: 12,
                                        decoration: TextDecoration.lineThrough,
                                      ),
                                      textAlign: TextAlign.left,
                                    ),
                                  ),
                                ] else ...[
                                  Expanded(
                                    child: Text(
                                      priceNow,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      textAlign: TextAlign.left,
                                      style: const TextStyle(
                                        color: Colors.blueAccent,
                                        fontSize: 20,
                                        fontWeight: FontWeight.w900,
                                      ),
                                    ),
                                  ),
                                ],
                              ],
                            ),
                            Text(
                              _selectedVariant?.name ?? '',
                              textAlign: TextAlign.justify,
                              style: Theme.of(context).textTheme.titleMedium
                                  ?.copyWith(fontWeight: FontWeight.w600),
                            ),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                if (hasDiscount) ...[
                                  Text(
                                    "Discount ${_selectedVariant?.disc}%",
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Colors.red,
                                    ),
                                  ),

                                  Text(" | ", style: TextStyle(fontSize: 12)),
                                ],

                                Text(
                                  "Sold ${_selectedVariant?.sold}",
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    color: Colors.black54,
                                    fontSize: 12,
                                  ),
                                  textAlign: TextAlign.left,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 16),

                      Container(
                        width: double.infinity,
                        color: Colors.white,
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Select Type",
                              style: Theme.of(context).textTheme.bodySmall
                                  ?.copyWith(
                                    fontWeight: FontWeight.w800,
                                    color: Colors.grey,
                                  ),
                            ),
                            SizedBox(height: hasAnyDiscount ? 16 : 8),

                            ItemProductVariant(
                              items: s.productVariant,
                              selectedVariant: _selectedVariant,
                              onChanged: (picked) {
                                setState(() => _selectedVariant = picked);
                              },
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 16),

                      Container(
                        width: double.infinity,
                        color: Colors.white,
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Description",
                              style: Theme.of(context).textTheme.bodySmall
                                  ?.copyWith(
                                    fontWeight: FontWeight.w800,
                                    color: Colors.grey,
                                  ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              s.product.description,
                              textAlign: TextAlign.justify,
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                          ],
                        ),
                      ),
                    ],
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
