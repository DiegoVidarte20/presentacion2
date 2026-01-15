import 'package:flutter/material.dart';
import '../ui/glass_image_slide.dart';

class Slide40 extends StatelessWidget {
  const Slide40({super.key});

  @override
  Widget build(BuildContext context) {
    return const GlassImageSlide(
      assetPaths: [
        'assets/slide40/slide40.jpg',
      ],
    );
  }
}
