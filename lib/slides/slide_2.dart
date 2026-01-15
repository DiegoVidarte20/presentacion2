import 'package:flutter/material.dart';
import '../ui/glass_image_slide.dart';

class Slide02 extends StatelessWidget {
  const Slide02({super.key});

  @override
  Widget build(BuildContext context) {
    return const GlassImageSlide(
      assetPaths: [
        'assets/slide2/slide2.jpg',
        // 'assets/slide2/img2.jpg',
        // 'assets/slide2/img3.jpg',
        // 'assets/slide2/img4.jpg',
      ],
    );
  }
}
