import 'package:flutter/material.dart';
import 'package:appointment_booking/constants/all_colors.dart';
import 'package:wheel_slider/wheel_slider.dart';

class WeightScaleWidget extends StatefulWidget {
  final double initialWeight;
  final double minWeight;
  final double maxWeight;
  final WheelSlider Function(
    BuildContext context,
    int totalCount,
    int initValue,
    ValueChanged<dynamic> onValueChanged,
  )?
  wheelSliderBuilder;

  const WeightScaleWidget({
    super.key,
    required this.initialWeight,
    required this.minWeight,
    required this.maxWeight,
    this.wheelSliderBuilder,
  });

  @override
  _WeightScaleWidgetState createState() => _WeightScaleWidgetState();
}

class _WeightScaleWidgetState extends State<WeightScaleWidget> {
  late double _currentWeight;

  @override
  void initState() {
    super.initState();
    _currentWeight = widget.initialWeight;
  }

  @override
  Widget build(BuildContext context) {
    final int totalCount = ((widget.maxWeight - widget.minWeight) * 10).toInt();
    final int initValue = ((widget.initialWeight - widget.minWeight) * 10)
        .toInt();

    void handleValueChanged(dynamic val) {
      setState(() {
        final numVal = (val is num) ? val.toDouble() : 0.0;
        _currentWeight = widget.minWeight + numVal / 10;
      });
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          '${_currentWeight.toStringAsFixed(1)}kg',
          style: TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 20),
        SizedBox(
          height: 80,
          child:
              widget.wheelSliderBuilder?.call(
                context,
                totalCount,
                initValue,
                handleValueChanged,
              ) ??
              WheelSlider(
                totalCount: totalCount,
                initValue: initValue,
                onValueChanged: handleValueChanged,
                showPointer: true,
                lineColor: kBlack,
                pointerWidth: 5,
                isVibrate: true,
                isInfinite: true,
                scrollPhysics: BouncingScrollPhysics(),
                pointerColor: kBlack,
                pointerHeight: 60,
                itemSize: 80,
                horizontalListWidth: MediaQuery.of(context).size.width,
                listHeight: 40,
              ),
        ),
      ],
    );
  }
}
