import 'dart:ui' show ImageFilter;
import 'package:flutter/material.dart';

class Slide12 extends StatelessWidget {
  const Slide12({super.key});

  static const List<String> _paths = [
    'assets/slide12/slide12_1.jpg',
    'assets/slide12/slide12_2.jpg',
    'assets/slide12/slide12_3.jpg',
  ];

  @override
  Widget build(BuildContext context) {
    // === mismo estilo glass que usabas ===
    const panelPadding = EdgeInsets.all(54);
    const imagePadding = EdgeInsets.all(22);
    const panelRadius = 34.0;
    const imageRadius = 26.0;

    const blurSigma = 18.0;
    const glassAlpha = 0.06;
    const borderAlpha = 0.14;

    return SizedBox.expand(
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Fondo
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: Alignment(-0.55, -0.35),
                radius: 1.25,
                colors: [Color(0xFF0B1F3A), Color(0xFF06121F)],
              ),
            ),
          ),

          // Overlay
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

          // Glow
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

          // Panel glass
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
                      child: _TwoTopOneCenterBottom(paths: _paths),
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

class _TwoTopOneCenterBottom extends StatelessWidget {
  final List<String> paths;
  const _TwoTopOneCenterBottom({required this.paths});

  @override
  Widget build(BuildContext context) {
    final p = List<String>.from(paths);
    while (p.length < 3) p.add(p.isNotEmpty ? p.last : '');

    return LayoutBuilder(
      builder: (context, c) {
        final gap = 18.0;

        // Tamaño uniforme (2 columnas arriba)
        final cardW = (c.maxWidth - gap) / 2;
        final cardH = (c.maxHeight - gap) / 2;

        Widget card(String path, {double? w}) => SizedBox(
              width: w ?? cardW,
              height: cardH,
              child: _ImgCard(path: path),
            );

        return Column(
          children: [
            // ===== Arriba: 2 =====
            Row(
              children: [
                card(p[0]),
                SizedBox(width: gap),
                card(p[1]),
              ],
            ),

            SizedBox(height: gap),

            // ===== Abajo: 1 centrada =====
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                card(p[2], w: cardW), // mismo tamaño que las de arriba
              ],
            ),
          ],
        );
      },
    );
  }
}

class _ImgCard extends StatelessWidget {
  final String path;
  const _ImgCard({required this.path});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(18),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: Colors.black.withValues(alpha: 0.18),
          border: Border.all(color: Colors.white.withValues(alpha: 0.10)),
        ),
        child: path.isEmpty
            ? const Center(child: Icon(Icons.broken_image_outlined, size: 42))
            : Image.asset(
                path,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) =>
                    const Center(child: Icon(Icons.broken_image_outlined, size: 42)),
              ),
      ),
    );
  }
}
