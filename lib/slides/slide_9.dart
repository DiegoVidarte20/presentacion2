import 'package:flutter/material.dart';
import '../ui/glass_image_slide.dart';

class Slide09 extends StatelessWidget {
  const Slide09({super.key});

  @override
  Widget build(BuildContext context) {
    return const GlassImageSlide(
      assetPaths: [
        'assets/slide9/slide9.jpg',
        // 'assets/slide2/img2.jpg',
        // 'assets/slide2/img3.jpg',
        // 'assets/slide2/img4.jpg',
      ],
    );
  }
}
