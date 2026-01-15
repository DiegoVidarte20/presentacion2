import 'dart:ui' show ImageFilter;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'slide_1.dart';
import 'slide_2.dart';
import 'slide_3.dart';
import 'slide_4.dart';
import 'slide_5.dart';
import 'slide_6.dart';
import 'slide_7.dart';
import 'slide_8.dart';
import 'slide_9.dart';
import 'slide_10.dart';

import 'slide_11.dart';
import 'slide_12.dart';
import 'slide_13.dart';
import 'slide_14.dart';
import 'slide_15.dart';
import 'slide_16.dart';
import 'slide_17.dart';
import 'slide_18.dart';
import 'slide_19.dart';
import 'slide_20.dart';

import 'slide_21.dart';
import 'slide_22.dart';
import 'slide_23.dart';
import 'slide_24.dart';
import 'slide_25.dart';
import 'slide_26.dart';
import 'slide_27.dart';
import 'slide_28.dart';
import 'slide_29.dart';
import 'slide_30.dart';

import 'slide_31.dart';
import 'slide_32.dart';
import 'slide_33.dart';
import 'slide_34.dart';
import 'slide_35.dart';
import 'slide_36.dart';
import 'slide_37.dart';
import 'slide_38.dart';
import 'slide_39.dart';
import 'slide_40.dart';

import 'slide_41.dart';
import 'slide_42.dart';
import 'slide_43.dart';
import 'slide_44.dart';
import 'slide_45.dart';
import 'slide_46.dart';
import 'slide_47.dart';
import 'slide_48.dart';
import 'slide_49.dart';
import 'slide_50.dart';

import 'slide_51.dart';
import 'slide_52.dart';
import 'slide_53.dart';
import 'slide_54.dart';
import 'slide_55.dart';
import 'slide_56.dart';
import 'slide_57.dart';
import 'slide_58.dart';


class Slides extends StatefulWidget {
  const Slides({super.key});

  @override
  State<Slides> createState() => _SlidesState();
}

class _SlidesState extends State<Slides> {
  int _index = 0;
  int _dir = 1; // 1 = next, -1 = prev

  late final List<Widget> _slides = const [
    Slide01(),
    Slide02(),
    Slide03(),
    Slide04(),
    Slide05(),
    Slide06(),
    Slide07(),
    Slide08(),
    Slide09(),
    Slide10(),
    Slide11(),
    Slide12(),
    Slide13(),
    Slide14(),
    Slide15(),
    Slide16(),
    Slide17(),
    Slide18(),
    Slide19(),
    Slide20(),
    Slide21(),
    Slide22(),
    Slide23(),
    Slide24(),
    Slide25(),
    Slide26(),
    Slide27(),
    Slide28(),
    Slide29(),
    Slide30(),
    Slide31(),
    Slide32(),
    Slide33(),
    Slide34(),
    Slide35(),
    Slide36(),
    Slide37(),
    Slide38(),
    Slide39(),
    Slide40(),
    Slide41(),
    Slide42(),
    Slide43(),
    Slide44(),
    Slide45(),
    Slide46(),
    Slide47(),
    Slide48(),
    Slide49(),
    Slide50(),
    Slide51(),
    Slide52(),
    Slide53(),
    Slide54(),
    Slide55(),
    Slide56(),
    Slide57(),
    Slide58(),
  ];

  int get _total => _slides.length;

  void _next() {
    _dir = 1;
    setState(() => _index = (_index + 1).clamp(0, _total - 1));
  }

  void _prev() {
    _dir = -1;
    setState(() => _index = (_index - 1).clamp(0, _total - 1));
  }

  KeyEventResult _onKey(FocusNode node, RawKeyEvent event) {
    if (event is! RawKeyDownEvent) return KeyEventResult.ignored;

    final key = event.logicalKey;

    if (key == LogicalKeyboardKey.arrowRight ||
        key == LogicalKeyboardKey.pageDown ||
        key == LogicalKeyboardKey.space) {
      _next();
      return KeyEventResult.handled;
    }

    if (key == LogicalKeyboardKey.arrowLeft ||
        key == LogicalKeyboardKey.pageUp) {
      _prev();
      return KeyEventResult.handled;
    }

    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ✅ opcional, por si algo se pinta fuera:
      backgroundColor: const Color(0xFF06121F),
      body: Focus(
        autofocus: true,
        onKey: _onKey,
        child: GestureDetector(
          onHorizontalDragEnd: (d) {
            if ((d.primaryVelocity ?? 0) < 0) _next();
            if ((d.primaryVelocity ?? 0) > 0) _prev();
          },
          child: Stack(
            children: [
              // ✅ Fondo fijo anti-flash blanco
              const Positioned.fill(
                child: ColoredBox(
                  color: Color(0xFF06121F),
                ),
              ),

              AnimatedSwitcher(
                duration: const Duration(milliseconds: 600),
                switchInCurve: Curves.easeOutCubic,
                switchOutCurve: Curves.easeInCubic,
                layoutBuilder: (currentChild, previousChildren) {
                  return Stack(
                    fit: StackFit.expand,
                    children: <Widget>[
                      ...previousChildren,
                      if (currentChild != null) currentChild,
                    ],
                  );
                },
                transitionBuilder: (child, anim) {
                  final isIncoming = child.key == ValueKey(_index);

                  final curved = CurvedAnimation(
                    parent: anim,
                    curve: Curves.easeOutCubic,
                    reverseCurve: Curves.easeInCubic,
                  );

                  final rotate = Tween<double>(
                    begin: isIncoming ? (0.55 * _dir) : 0.0,
                    end: isIncoming ? 0.0 : (-0.55 * _dir),
                  ).animate(curved);

                  final scale = Tween<double>(
                    begin: isIncoming ? 0.98 : 1.0,
                    end: isIncoming ? 1.0 : 1.02,
                  ).animate(curved);

                  final opacity = Tween<double>(
                    begin: isIncoming ? 0.0 : 1.0,
                    end: isIncoming ? 1.0 : 0.0,
                  ).animate(CurvedAnimation(
                    parent: anim,
                    curve: const Interval(0.05, 1.0, curve: Curves.easeOut),
                    reverseCurve:
                        const Interval(0.0, 0.95, curve: Curves.easeIn),
                  ));

                  final blur = Tween<double>(
                    begin: isIncoming ? 10.0 : 0.0,
                    end: isIncoming ? 0.0 : 8.0,
                  ).animate(curved);

                  final glow = Tween<double>(
                    begin: isIncoming ? 0.9 : 0.0,
                    end: 0.0,
                  ).animate(curved);

                  return AnimatedBuilder(
                    animation: Listenable.merge([rotate, scale, opacity, blur, glow]),
                    builder: (context, _) {
                      final m = Matrix4.identity()
                        ..setEntry(3, 2, 0.0012)
                        ..rotateY(rotate.value);

                      return Opacity(
                        opacity: opacity.value.clamp(0.0, 1.0),
                        child: Transform(
                          alignment: Alignment.center,
                          transform: m,
                          child: Transform.scale(
                            scale: scale.value,
                            child: Stack(
                              fit: StackFit.expand,
                              children: [
                                ImageFiltered(
                                  imageFilter: ImageFilter.blur(
                                    sigmaX: blur.value,
                                    sigmaY: blur.value,
                                  ),
                                  child: child,
                                ),
                                IgnorePointer(
                                  child: Opacity(
                                    opacity: glow.value.clamp(0.0, 1.0),
                                    child: DecoratedBox(
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          begin: _dir == 1
                                              ? Alignment.centerLeft
                                              : Alignment.centerRight,
                                          end: _dir == 1
                                              ? Alignment.centerRight
                                              : Alignment.centerLeft,
                                          colors: const [
                                            Color.fromARGB(0, 0, 255, 220),
                                            Color.fromARGB(85, 0, 255, 220),
                                            Color.fromARGB(0, 0, 255, 220),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  );
                },
                child: SizedBox.expand(
                  key: ValueKey(_index),
                  child: _slides[_index],
                ),
              ),

              Positioned(
                left: 18,
                bottom: 12,
                child: Text(
                  '${_index + 1}/$_total',
                  style: const TextStyle(
                    color: Color.fromARGB(135, 255, 255, 255),
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
