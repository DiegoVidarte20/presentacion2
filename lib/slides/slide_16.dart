import 'package:flutter/material.dart';
import '../ui/glass_image_slide.dart';

class Slide16 extends StatelessWidget {
  const Slide16({super.key});

  @override
  Widget build(BuildContext context) {
    return const GlassImageSlide(
      assetPaths: [
        'assets/slide16/slide16.jpg',
      ],
    );
  }
}
