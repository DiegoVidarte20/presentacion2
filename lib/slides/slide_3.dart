import 'package:flutter/material.dart';
import '../ui/glass_image_slide.dart';

class Slide03 extends StatelessWidget {
  const Slide03({super.key});

  @override
  Widget build(BuildContext context) {
    return const GlassImageSlide(
      assetPaths: [
        'assets/slide3/slide3.jpg',
        // 'assets/slide2/img2.jpg',
        // 'assets/slide2/img3.jpg',
        // 'assets/slide2/img4.jpg',
      ],
    );
  }
}
