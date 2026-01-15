import 'package:flutter/material.dart';
import '../ui/glass_image_slide.dart';

class Slide11 extends StatelessWidget {
  const Slide11({super.key});

  @override
  Widget build(BuildContext context) {
    return const GlassImageSlide(
      assetPaths: [
        'assets/slide11/slide11_1.jpg',
        'assets/slide11/slide11_2.png',
        'assets/slide11/slide11_3.jpg',
        'assets/slide11/slide11_4.jpg',
      ],
    );
  }
}
