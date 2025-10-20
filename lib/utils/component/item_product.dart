import 'package:flutter/material.dart';
import 'package:flutter_satya_test_code/domain/entities/product_entity.dart';
import 'package:flutter_satya_test_code/utils/helper/currency_helper.dart';

class ItemProduct extends StatelessWidget {
  final ProductEntity data;
  final VoidCallback? onTap;
  const ItemProduct({super.key, required this.data, this.onTap});

  @override
  Widget build(BuildContext context) {
    final hasDiscount = data.discount > 0 && data.discount < 100;
    final discountPct = (data.discount.clamp(0, 100)) / 100.0;

    int disc(int v) => (v - (v * discountPct)).round();

    final int minNow = hasDiscount ? disc(data.minPrice) : data.minPrice;
    final int maxNow = hasDiscount ? disc(data.maxPrice) : data.maxPrice;

    final String priceNow = (minNow == maxNow)
        ? 'Rp${rupiah(minNow)}'
        : 'Rp${rupiah(minNow)} - Rp${rupiah(maxNow)}';

    final String? priceOld = hasDiscount
        ? (data.minPrice == data.maxPrice
              ? 'Rp${rupiah(data.minPrice)}'
              : 'Rp${rupiah(data.minPrice)} - Rp${rupiah(data.maxPrice)}')
        : null;

    final radius = BorderRadius.circular(12);

    return LayoutBuilder(
      builder: (context, constraints) {
        final widthImage = constraints.maxWidth * 0.35;

        return Padding(
          padding: EdgeInsets.all(8),
          child: SizedBox(
            width: double.infinity,
            child: Material(
              color: Colors.white,
              elevation: 6,
              shape: RoundedRectangleBorder(borderRadius: radius),
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: onTap,
                customBorder: RoundedRectangleBorder(borderRadius: radius),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Image.network(
                      data.imageName,
                      width: widthImage,
                      height: widthImage,
                      fit: BoxFit.cover,
                    ),
                    Expanded(
                      child: Padding(
                        padding: EdgeInsets.only(
                          top: 8,
                          bottom: 8,
                          left: 8,
                          right: 16,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (hasDiscount) ...[
                              Text(
                                "Discount ${data.discount}%",
                                style: TextStyle(
                                  fontSize: 10,
                                  color: Colors.red,
                                ),
                              ),
                              const SizedBox(height: 2),
                            ],

                            Text(
                              data.name,
                              textAlign: TextAlign.justify,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: Colors.black,
                              ),
                            ),

                            if (priceOld != null) ...[
                              SizedBox(height: 2),
                              Text(
                                priceOld,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  color: Colors.black54,
                                  fontSize: 11,
                                  decoration: TextDecoration.lineThrough,
                                ),
                                textAlign: TextAlign.left,
                              ),
                            ],

                            SizedBox(height: 2),

                            Text(
                              priceNow,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: Colors.blueAccent,
                                fontWeight: FontWeight.w700,
                              ),
                              textAlign: TextAlign.left,
                            ),

                            SizedBox(height: 2),

                            Text(
                              "Sold ${data.sold} Product",
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: Colors.black54,
                                fontSize: 11,
                              ),
                              textAlign: TextAlign.left,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
