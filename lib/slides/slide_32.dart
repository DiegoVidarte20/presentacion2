import 'package:flutter/material.dart';
import '../ui/glass_image_slide.dart';

class Slide32 extends StatelessWidget {
  const Slide32({super.key});

  @override
  Widget build(BuildContext context) {
    return const GlassImageSlide(
      assetPaths: [
        'assets/slide32/slide32.jpg',
      ],
    );
  }
}
