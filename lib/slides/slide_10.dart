import 'package:flutter/material.dart';
import '../ui/glass_image_slide.dart';

class Slide10 extends StatelessWidget {
  const Slide10({super.key});

  @override
  Widget build(BuildContext context) {
    return const GlassImageSlide(
      assetPaths: [
        'assets/slide10/slide10_1.jpg',
        'assets/slide10/slide10_2.jpg',
        'assets/slide10/slide10_3.jpg',
        'assets/slide10/slide10_4.jpg',
        'assets/slide10/slide10_5.jpg',
        
      ],
    );
  }
}
