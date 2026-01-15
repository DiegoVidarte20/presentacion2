import 'dart:ui' show ImageFilter;
import 'package:flutter/material.dart';

class GlassImageSlide extends StatelessWidget {
  final List<String> assetPaths;

  // Layout
  final EdgeInsets panelPadding;
  final EdgeInsets imagePadding;
  final double panelRadius;
  final double imageRadius;
  final BoxFit fit;

  // Glass tuning
  final double blurSigma;
  final double glassAlpha;   // 0..1
  final double borderAlpha;  // 0..1

  const GlassImageSlide({
    super.key,
    required this.assetPaths,
    this.panelPadding = const EdgeInsets.all(54),
    this.imagePadding = const EdgeInsets.all(22),
    this.panelRadius = 34,
    this.imageRadius = 26,
    this.fit = BoxFit.contain,
    this.blurSigma = 18,
    this.glassAlpha = 0.06,
    this.borderAlpha = 0.14,
  });

  const GlassImageSlide.single({
    super.key,
    required String assetPath,
    this.panelPadding = const EdgeInsets.all(54),
    this.imagePadding = const EdgeInsets.all(22),
    this.panelRadius = 34,
    this.imageRadius = 26,
    this.fit = BoxFit.contain,
    this.blurSigma = 18,
    this.glassAlpha = 0.06,
    this.borderAlpha = 0.14,
  }) : assetPaths = const [];

  @override
  Widget build(BuildContext context) {
    final List<String> paths =
    assetPaths.isNotEmpty ? assetPaths : const <String>[];


    return SizedBox.expand(
      child: Stack(
        fit: StackFit.expand,
        children: [
          // ===== Fondo base oscuro =====
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: Alignment(-0.55, -0.35),
                radius: 1.25,
                colors: [
                  Color(0xFF0B1F3A),
                  Color(0xFF06121F),
                ],
              ),
            ),
          ),

          // ===== Overlay cinematic =====
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: [
                    Color(0xFF2EC4FF).withValues(alpha: 0.14),
                    Colors.black.withValues(alpha: 0.30),
                    Color(0xFFFF2B2B).withValues(alpha: 0.10),
                  ],
                ),
              ),
            ),
          ),
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withValues(alpha: 0.10),
                    Colors.black.withValues(alpha: 0.40),
                  ],
                ),
              ),
            ),
          ),

          // ===== Glow ambiental =====
          Positioned(
            right: -180,
            top: -160,
            child: Container(
              width: 560,
              height: 560,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    Color.fromARGB(70, 0, 255, 220),
                    Color.fromARGB(0, 0, 255, 220),
                  ],
                ),
              ),
            ),
          ),

          // ===== Glass panel + imagen(es) =====
          Padding(
            padding: panelPadding,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(panelRadius),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: blurSigma, sigmaY: blurSigma),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(panelRadius),
                    color: Colors.white.withValues(alpha: glassAlpha),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: borderAlpha),
                      width: 1,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.30),
                        blurRadius: 30,
                        offset: const Offset(0, 18),
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: imagePadding,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(imageRadius),
                      child: _ImagesBody(
                        assetPaths: paths,
                        fit: fit,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ImagesBody extends StatelessWidget {
  final List<String> assetPaths;
  final BoxFit fit;

  const _ImagesBody({
    required this.assetPaths,
    required this.fit,
  });

  @override
  Widget build(BuildContext context) {
    if (assetPaths.isEmpty) {
      return const ColoredBox(
        color: Colors.transparent,
        child: Center(
          child: Text(
            'No image',
            style: TextStyle(color: Colors.white70),
          ),
        ),
      );
    }

    // 1 imagen: simple
    if (assetPaths.length == 1) {
      return Image.asset(assetPaths.first, fit: fit);
    }

    // Varias imágenes: grid 2 columnas (pro y simple)
    return LayoutBuilder(
      builder: (_, c) {
        final cols = assetPaths.length <= 4 ? 2 : 3;
        final spacing = 14.0;

        return GridView.builder(
          padding: const EdgeInsets.all(0),
          physics: const NeverScrollableScrollPhysics(),
          itemCount: assetPaths.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: cols,
            crossAxisSpacing: spacing,
            mainAxisSpacing: spacing,
            childAspectRatio: c.maxWidth / c.maxHeight * 0.95,
          ),
          itemBuilder: (_, i) {
            return ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: Image.asset(
                assetPaths[i],
                fit: BoxFit.cover, // grid se ve mejor con cover
              ),
            );
          },
        );
      },
    );
  }
}
