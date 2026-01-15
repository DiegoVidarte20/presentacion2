import 'package:flutter/material.dart';
import '../ui/glass_image_slide.dart';

class Slide45 extends StatelessWidget {
  const Slide45({super.key});

  @override
  Widget build(BuildContext context) {
    return const GlassImageSlide(
      assetPaths: [
        'assets/slide45/slide45.jpg',
      ],
    );
  }
}
