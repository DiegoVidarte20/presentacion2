import 'package:flutter/material.dart';
import '../ui/glass_image_slide.dart';

class Slide07 extends StatelessWidget {
  const Slide07({super.key});

  @override
  Widget build(BuildContext context) {
    return const GlassImageSlide(
      assetPaths: [
        'assets/slide7/slide7.jpg',
        // 'assets/slide2/img2.jpg',
        // 'assets/slide2/img3.jpg',
        // 'assets/slide2/img4.jpg',
      ],
    );
  }
}
