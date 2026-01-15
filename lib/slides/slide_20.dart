import 'package:flutter/material.dart';
import '../ui/glass_image_slide.dart';

class Slide20 extends StatelessWidget {
  const Slide20({super.key});

  @override
  Widget build(BuildContext context) {
    return const GlassImageSlide(
      assetPaths: [
        'assets/slide20/slide20.jpg',
      ],
    );
  }
}
