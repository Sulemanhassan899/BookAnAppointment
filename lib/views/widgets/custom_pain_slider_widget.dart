// ignore_for_file: use_super_parameters, library_private_types_in_public_api, prefer_const_literals_to_create_immutables

import 'package:flutter/material.dart';

class CustomPainSlider extends StatefulWidget {
  final double value;
  final ValueChanged<double> onChanged;

  const CustomPainSlider({
    Key? key,
    required this.value,
    required this.onChanged,
  }) : super(key: key);

  @override
  _CustomPainSliderState createState() => _CustomPainSliderState();
}

class _CustomPainSliderState extends State<CustomPainSlider> {
  static const double _sliderWidth = 400;
  static const double _sliderHeight = 18.0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          alignment: Alignment.topCenter,
          children: [
            Container(
              width: _sliderWidth,
              height: _sliderHeight,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                gradient: LinearGradient(
                  colors: [
                    Color(0xFF8CD867),
                    Color(0xFFFFEB3B),
                    Color(0xFFF44336),
                  ],
                ),
              ),
            ),
            Positioned(
              left: widget.value * (_sliderWidth / 7),
              child: Container(
                width: _sliderHeight,
                height: _sliderHeight,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white,
                  border: Border.all(color: Colors.black, width: 4),
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 10),
      ],
    );
  }
}
