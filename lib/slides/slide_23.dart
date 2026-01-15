import 'package:flutter/material.dart';
import '../ui/glass_image_slide.dart';

class Slide23 extends StatelessWidget {
  const Slide23({super.key});

  @override
  Widget build(BuildContext context) {
    return const GlassImageSlide(
      assetPaths: [
        'assets/slide23/slide23.jpg',
      ],
    );
  }
}
