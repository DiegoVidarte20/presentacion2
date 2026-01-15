import 'package:flutter/material.dart';
import '../ui/glass_image_slide.dart';

class Slide42 extends StatelessWidget {
  const Slide42({super.key});

  @override
  Widget build(BuildContext context) {
    return const GlassImageSlide(
      assetPaths: [
        'assets/slide42/slide42.jpg',
      ],
    );
  }
}
