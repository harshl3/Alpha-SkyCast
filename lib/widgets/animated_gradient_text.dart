import 'package:flutter/material.dart';
import 'dart:math';
class AnimatedGradientText extends StatefulWidget {
  final String text;
  final double fontSize;
  final FontWeight fontWeight;
  final List<Color> colors;
  final Duration duration;
  final List<Shadow>? shadows;

  const AnimatedGradientText({
    super.key,
    required this.text,
    this.fontSize = 36,
    this.fontWeight = FontWeight.w800,
    this.colors = const [
      Colors.white,
      Colors.blue,
      Colors.purple,
      Colors.pink,
      Colors.orange,
      Colors.yellow,
    ],
    this.duration = const Duration(seconds: 3),
    this.shadows,
  });

  @override
  State<AnimatedGradientText> createState() => _AnimatedGradientTextState();
}

class _AnimatedGradientTextState extends State<AnimatedGradientText>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: widget.duration,
      vsync: this,
    );
    _animation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    ));
    _controller.repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return ShaderMask(
          shaderCallback: (bounds) {
            return LinearGradient(
              colors: widget.colors,
              stops: List.generate(widget.colors.length, (index) {
                return (index / (widget.colors.length - 1) + _animation.value) % 1.0;
              }),
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ).createShader(bounds);
          },
          child: Transform.scale(
              scale: 0.95 + (0.05 * (0.5 + 0.5 * sin(2 * pi * _animation.value))),
            // scale: 0.95 + (0.05 * (0.5 + 0.5 * (2 * 3.14159 * _animation.value).sin())),
            child: Text(
              widget.text,
              style: TextStyle(
                fontSize: widget.fontSize,
                fontWeight: widget.fontWeight,
                color: Colors.white,
                shadows: widget.shadows ?? [
                  Shadow(
                    color: Colors.black.withOpacity(0.3),
                    offset: const Offset(0, 2),
                    blurRadius: 4,
                  ),
                  Shadow(
                    color: Colors.blue.withOpacity(0.5),
                    offset: const Offset(0, 0),
                    blurRadius: 8,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

