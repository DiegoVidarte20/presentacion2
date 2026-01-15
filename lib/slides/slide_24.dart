import 'package:flutter/material.dart';
import '../ui/glass_image_slide.dart';

class Slide24 extends StatelessWidget {
  const Slide24({super.key});

  @override
  Widget build(BuildContext context) {
    return const GlassImageSlide(
      assetPaths: [
        'assets/slide24/slide24.jpg',
      ],
    );
  }
}
