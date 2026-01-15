import 'package:flutter/material.dart';
import '../ui/glass_image_slide.dart';

class Slide30 extends StatelessWidget {
  const Slide30({super.key});

  @override
  Widget build(BuildContext context) {
    return const GlassImageSlide(
      assetPaths: [
        'assets/slide30/slide30.jpg',
      ],
    );
  }
}
