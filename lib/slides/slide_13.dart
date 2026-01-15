import 'package:flutter/material.dart';
import '../ui/glass_image_slide.dart';

class Slide13 extends StatelessWidget {
  const Slide13({super.key});

  @override
  Widget build(BuildContext context) {
    return const GlassImageSlide(
      assetPaths: [
        'assets/slide13/slide13.jpg',
      ],
    );
  }
}
