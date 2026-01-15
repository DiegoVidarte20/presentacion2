import 'package:flutter/material.dart';
import '../ui/glass_image_slide.dart';

class Slide21 extends StatelessWidget {
  const Slide21({super.key});

  @override
  Widget build(BuildContext context) {
    return const GlassImageSlide(
      assetPaths: [
        'assets/slide21/slide21.jpg',
      ],
    );
  }
}
