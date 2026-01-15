import 'package:flutter/material.dart';
import '../ui/glass_image_slide.dart';

class Slide15 extends StatelessWidget {
  const Slide15({super.key});

  @override
  Widget build(BuildContext context) {
    return const GlassImageSlide(
      assetPaths: [
        'assets/slide15/slide15.jpg',
      ],
    );
  }
}
