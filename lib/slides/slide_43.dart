import 'package:flutter/material.dart';
import '../ui/glass_image_slide.dart';

class Slide43 extends StatelessWidget {
  const Slide43({super.key});

  @override
  Widget build(BuildContext context) {
    return const GlassImageSlide(
      assetPaths: [
        'assets/slide43/slide43_1.jpg',
        'assets/slide43/slide43_2.jpg',
        'assets/slide43/slide43_3.jpg',
      ],
    );
  }
}
