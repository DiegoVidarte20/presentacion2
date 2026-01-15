import 'package:flutter/material.dart';
import '../ui/glass_image_slide.dart';

class Slide08 extends StatelessWidget {
  const Slide08({super.key});

  @override
  Widget build(BuildContext context) {
    return const GlassImageSlide(
      assetPaths: [
        'assets/slide8/slide8.jpg',
        // 'assets/slide2/img2.jpg',
        // 'assets/slide2/img3.jpg',
        // 'assets/slide2/img4.jpg',
      ],
    );
  }
}
