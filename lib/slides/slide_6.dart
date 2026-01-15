import 'package:flutter/material.dart';
import '../ui/glass_image_slide.dart';

class Slide06 extends StatelessWidget {
  const Slide06({super.key});

  @override
  Widget build(BuildContext context) {
    return const GlassImageSlide(
      assetPaths: [
        'assets/slide6/slide6.jpg',
        // 'assets/slide2/img2.jpg',
        // 'assets/slide2/img3.jpg',
        // 'assets/slide2/img4.jpg',
      ],
    );
  }
}
