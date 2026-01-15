import 'package:flutter/material.dart';
import '../ui/glass_image_slide.dart';

class Slide12 extends StatelessWidget {
  const Slide12({super.key});

  @override
  Widget build(BuildContext context) {
    return const GlassImageSlide(
      assetPaths: [
        'assets/slide12/slide12_1.jpg',
        'assets/slide12/slide12_2.jpg',
        'assets/slide12/slide12_3.jpg',
      ],
    );
  }
}
