import 'dart:ui' show ImageFilter;
import 'package:flutter/material.dart';

class Slide01 extends StatelessWidget {
  const Slide01({super.key});

  @override
  Widget build(BuildContext context) {
    // ✅ Más transparente
    const glassColor = Color.fromARGB(14, 255, 255, 255);
    const borderColor = Color.fromARGB(45, 255, 255, 255);

    return SizedBox.expand(
      child: Stack(
        fit: StackFit.expand,
        children: [
          // ===== Fondo: imagen =====
          Image.asset('assets/slide1/slide1.jpg', fit: BoxFit.cover),

          // ✅ Overlay más suave para que se vea más la imagen
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color.fromARGB(70, 0, 0, 0),
                  Color.fromARGB(90, 0, 0, 0),
                ],
              ),
            ),
          ),

          // Vignette suave (menos agresivo)
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: Alignment(0.0, -0.10),
                radius: 1.20,
                colors: [
                  Color.fromARGB(0, 0, 0, 0),
                  Color.fromARGB(120, 0, 0, 0),
                ],
              ),
            ),
          ),

          // Glow ambient (derecha arriba)
          Positioned(
            right: -140,
            top: -120,
            child: Container(
              width: 520,
              height: 520,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    Color.fromARGB(60, 0, 255, 220),
                    Color.fromARGB(0, 0, 255, 220),
                  ],
                ),
              ),
            ),
          ),

          // ===== Glass card =====
          Center(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(28),
              child: BackdropFilter(
                // ✅ blur menor para que el fondo se sienta más presente
                filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
                child: Container(
                  width: 1120,
                  height: 380,
                  decoration: BoxDecoration(
                    color: glassColor,
                    borderRadius: BorderRadius.circular(28),
                    border: Border.all(color: borderColor, width: 1),
                    boxShadow: const [
                      BoxShadow(
                        color: Color.fromARGB(70, 0, 0, 0),
                        blurRadius: 24,
                        spreadRadius: 2,
                        offset: Offset(0, 14),
                      ),
                    ],
                  ),
                  child: Stack(
                    children: [
                      // highlight diagonal suave
                      const Positioned.fill(
                        child: IgnorePointer(
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [
                                  Color.fromARGB(38, 0, 255, 220),
                                  Color.fromARGB(0, 0, 255, 220),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),

                      // ✅ Texto centrado
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 52,
                          vertical: 44,
                        ),
                        child: Align(
                          alignment: Alignment.center,
                          child: SizedBox(
                            width: double
                                .infinity, // ✅ ocupa todo el ancho del card
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                // ctrlX WORKS centrado REAL
                                Center(
                                  child: RichText(
                                    textAlign: TextAlign.center,
                                    text: const TextSpan(
                                      style: TextStyle(
                                        fontSize: 62,
                                        fontWeight: FontWeight.w900,
                                        letterSpacing: 0.4,
                                        color: Colors.white,
                                      ),
                                      children: [
                                        TextSpan(text: 'ctrl'),
                                        TextSpan(
                                          text: 'X',
                                          style: TextStyle(
                                            color: Color(0xFFFF2B2B),
                                          ),
                                        ),
                                        TextSpan(text: ' WORKS'),
                                      ],
                                    ),
                                  ),
                                ),

                                const SizedBox(height: 18),

                                // línea roja centrada REAL
                                Center(
                                  child: Container(
                                    width: 560,
                                    height: 6,
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFFF2B2B),
                                      borderRadius: BorderRadius.circular(999),
                                      boxShadow: const [
                                        BoxShadow(
                                          color: Color.fromARGB(
                                            90,
                                            255,
                                            43,
                                            43,
                                          ),
                                          blurRadius: 16,
                                          spreadRadius: 1,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),

                                const SizedBox(height: 22),

                                const Center(
                                  child: Text(
                                    'Reflejando la Realidad',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontSize: 30,
                                      fontWeight: FontWeight.w500,
                                      color: Color.fromARGB(235, 255, 255, 255),
                                    ),
                                  ),
                                ),

                                const SizedBox(height: 10),

                                const Center(
                                  child: Text(
                                    'El Futuro de la Automatización',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontSize: 22,
                                      fontWeight: FontWeight.w400,
                                      color: Color.fromARGB(225, 255, 255, 255),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
