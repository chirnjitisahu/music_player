import 'package:flutter/material.dart';
import 'dart:math';

class EqualizerVisual extends StatefulWidget {
  @override
  _EqualizerVisualState createState() => _EqualizerVisualState();
}

class _EqualizerVisualState extends State<EqualizerVisual>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  List<double> heights = List.generate(40, (index) => 0);

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    )..addListener(() {
        setState(() {
          heights = List.generate(40, (index) => Random().nextDouble() * 40);
        });
      });
    _controller.repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: heights.map((height) {
          return Container(
            width: 4,
            height: height,
            margin: const EdgeInsets.symmetric(horizontal: 1.5),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(5),
            ),
          );
        }).toList(),
      ),
    );
  }
}
