import 'package:flutter/material.dart';
import '../ui/glass_image_slide.dart';

class Slide25 extends StatelessWidget {
  const Slide25({super.key});

  @override
  Widget build(BuildContext context) {
    return const GlassImageSlide(
      assetPaths: [
        'assets/slide25/slide25.jpg',
      ],
    );
  }
}
