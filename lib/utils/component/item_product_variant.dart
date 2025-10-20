import 'package:flutter/material.dart';
import 'package:flutter_satya_test_code/domain/entities/product_entity.dart';

class ItemProductVariant extends StatelessWidget {
  final List<ProductVariantEntity> items;
  final ProductVariantEntity? selectedVariant;
  final ValueChanged<ProductVariantEntity> onChanged;

  const ItemProductVariant({
    super.key,
    required this.items,
    required this.selectedVariant,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) return const SizedBox.shrink();

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      clipBehavior: Clip.none,
      child: Row(
        children: List.generate(items.length, (i) {
          final v = items[i];
          final isFirst = i == 0;
          final hasDisc = v.disc > 0;
          final spacerWidth = isFirst
              ? (hasDisc ? 20.0 : 0.0)
              : (hasDisc ? 20.0 : 16.0);

          return Row(
            children: [
              SizedBox(width: spacerWidth),
              _VariantChip(
                discount: v.disc,
                label: v.name,
                selected: v.id == selectedVariant?.id,
                onTap: () => onChanged(v),
              ),
            ],
          );
        }),
      ),
    );
  }
}

class _VariantChip extends StatelessWidget {
  final int discount;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _VariantChip({
    required this.discount,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(10);
    final bgColor = selected ? Colors.blueAccent : const Color(0xFFF1F3F5);
    final textColor = selected ? Colors.white : const Color(0xFF222222);

    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          decoration: BoxDecoration(color: bgColor, borderRadius: radius),
          child: InkWell(
            onTap: onTap,
            borderRadius: radius,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    label,
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      color: textColor,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),

        if (discount > 0)
          Positioned(
            left: -16,
            top: -16,
            child: IgnorePointer(child: _DiscountBadge(percent: discount)),
          ),
      ],
    );
  }
}

class _DiscountBadge extends StatelessWidget {
  final int percent;

  const _DiscountBadge({required this.percent});

  @override
  Widget build(BuildContext context) {
    const double size = 36;
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Colors.red,
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 4),
      ),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Text(
          '$percent%',
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 8,
            color: Colors.white,
            fontWeight: FontWeight.w900,
          ),
        ),
      ),
    );
  }
}
