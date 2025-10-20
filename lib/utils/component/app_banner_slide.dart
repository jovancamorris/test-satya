import 'dart:async';

import 'package:flutter/material.dart';

@immutable
class SliderBanner {
  final String path;
  final bool isNetwork;
  final BoxFit fit;
  final String? semanticsLabel;

  const SliderBanner._(
    this.path, {
    required this.isNetwork,
    this.fit = BoxFit.cover,
    this.semanticsLabel,
  });

  const SliderBanner.asset(
    String assetPath, {
    BoxFit fit = BoxFit.cover,
    String? semanticsLabel,
  }) : this._(
         assetPath,
         isNetwork: false,
         fit: fit,
         semanticsLabel: semanticsLabel,
       );

  const SliderBanner.network(
    String url, {
    BoxFit fit = BoxFit.cover,
    String? semanticsLabel,
  }) : this._(url, isNetwork: true, fit: fit, semanticsLabel: semanticsLabel);
}

class AppBannerSlider extends StatefulWidget {
  const AppBannerSlider({
    super.key,
    required this.items,
    this.height = 180,
    this.borderRadius = const BorderRadius.all(Radius.circular(0)),
    this.autoPlay = false,
    this.autoPlayInterval = const Duration(seconds: 4),
    this.onTap,
    this.viewportFraction = 1.0,
    this.showDots = true,
    this.activeDotWidth = 16,
    this.dotSize = 6,
    this.dotSpacing = 6,
    this.activeDotColor,
    this.dotColor,
    this.loop = true,
    this.padding,
  }) : assert(viewportFraction > 0 && viewportFraction <= 1.0);

  final List<SliderBanner> items;

  final double height;

  final BorderRadius borderRadius;

  final bool autoPlay;

  final Duration autoPlayInterval;

  final void Function(int index)? onTap;

  final double viewportFraction;

  final bool showDots;

  final double activeDotWidth;

  final double dotSize;

  final double dotSpacing;

  final Color? activeDotColor;
  final Color? dotColor;

  final bool loop;

  final EdgeInsetsGeometry? padding;

  @override
  State<AppBannerSlider> createState() => _AppBannerSliderState();
}

class _AppBannerSliderState extends State<AppBannerSlider> {
  late final PageController _controller;
  Timer? _timer;
  int _index = 0;

  @override
  void initState() {
    super.initState();
    _controller = PageController(viewportFraction: widget.viewportFraction);
    if (widget.autoPlay && widget.items.length > 1) {
      _timer = Timer.periodic(widget.autoPlayInterval, (_) => _next());
    }
  }

  void _next() {
    if (!mounted || widget.items.isEmpty) return;
    final last = widget.items.length - 1;
    int next = _index + 1;
    if (next > last) {
      if (!widget.loop) return;
      next = 0;
    }
    _controller.animateToPage(
      next,
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeOut,
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.items.isEmpty) {
      return SizedBox(height: widget.height);
    }

    final dotsColor = widget.dotColor ?? Colors.black.withValues(alpha: 0.4);
    final activeColor = widget.activeDotColor ?? Colors.white;

    final slider = SizedBox(
      height: widget.height,
      child: PageView.builder(
        controller: _controller,
        itemCount: widget.items.length,
        onPageChanged: (i) => setState(() => _index = i),
        itemBuilder: (context, i) {
          final item = widget.items[i];
          final image = item.isNetwork
              ? Image.network(
                  item.path,
                  fit: item.fit,
                  width: double.infinity,
                  height: double.infinity,
                  semanticLabel: item.semanticsLabel,
                  loadingBuilder: (c, w, ev) => ev == null
                      ? w
                      : const Center(
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                  errorBuilder: (c, e, s) =>
                      const Center(child: Icon(Icons.broken_image)),
                )
              : Image.asset(
                  item.path,
                  fit: item.fit,
                  width: double.infinity,
                  height: double.infinity,
                  semanticLabel: item.semanticsLabel,
                );

          return Padding(
            padding: widget.padding ?? EdgeInsets.zero,
            child: ClipRRect(
              borderRadius: widget.borderRadius,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Material(
                    color: Colors.black12,
                    child: InkWell(
                      onTap: widget.onTap == null
                          ? null
                          : () => widget.onTap!.call(i),
                      child: image,
                    ),
                  ),
                  if (widget.showDots)
                    Positioned(
                      left: 0,
                      right: 0,
                      bottom: 10,
                      child: _DotsIndicator(
                        length: widget.items.length,
                        index: _index,
                        dotSize: widget.dotSize,
                        activeWidth: widget.activeDotWidth,
                        spacing: widget.dotSpacing,
                        color: dotsColor,
                        activeColor: activeColor,
                      ),
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );

    return slider;
  }
}

class _DotsIndicator extends StatelessWidget {
  const _DotsIndicator({
    required this.length,
    required this.index,
    required this.dotSize,
    required this.activeWidth,
    required this.spacing,
    required this.color,
    required this.activeColor,
  });

  final int length;
  final int index;
  final double dotSize;
  final double activeWidth;
  final double spacing;
  final Color color;
  final Color activeColor;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Wrap(
        spacing: spacing,
        children: List.generate(length, (i) {
          final isActive = i == index;
          return AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            height: dotSize,
            width: isActive ? activeWidth : dotSize,
            decoration: BoxDecoration(
              color: isActive ? activeColor : color,
              borderRadius: BorderRadius.circular(dotSize),
            ),
          );
        }),
      ),
    );
  }
}
