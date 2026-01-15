import 'package:flutter/material.dart';
import '../ui/glass_image_slide.dart';

class Slide50 extends StatelessWidget {
  const Slide50({super.key});

  @override
  Widget build(BuildContext context) {
    return const GlassImageSlide(
      assetPaths: [
        'assets/slide50/slide50.jpg',
      ],
    );
  }
}
