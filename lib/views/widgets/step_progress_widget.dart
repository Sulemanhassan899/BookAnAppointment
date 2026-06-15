import 'dart:async';
import 'package:flutter/material.dart';
import 'package:easy_stepper/easy_stepper.dart';
import 'package:appointment_booking/constants/all_colors.dart';

enum StepStatus { pickup, onTheWay, dropOff }

class StepProgressWidget extends StatefulWidget {
  final VoidCallback onDropOffReached;

  const StepProgressWidget({super.key, required this.onDropOffReached});

  @override
  State<StepProgressWidget> createState() => _StepProgressWidgetState();
}

class _StepProgressWidgetState extends State<StepProgressWidget> {
  StepStatus currentStep = StepStatus.pickup;

  @override
  void initState() {
    super.initState();
    _startProgress();
  }

  void _startProgress() async {
    await Future.delayed(const Duration(seconds: 2));
    setState(() => currentStep = StepStatus.onTheWay);

    await Future.delayed(const Duration(seconds: 2));
    setState(() {
      currentStep = StepStatus.dropOff;
      widget.onDropOffReached(); // Call the callback here
    });
  }

  int get stepIndex => currentStep.index;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: EasyStepper(
        activeStep: stepIndex,
        stepRadius: 16,
        lineStyle: LineStyle(
          lineLength: 80,
          lineThickness: 3,
          lineType: LineType.normal,
          defaultLineColor: kPrimaryColor,
          activeLineColor: kPrimaryColor,
          unreachedLineColor: kGreyText,
        ),
        activeStepBorderColor: kPrimaryColor,
        activeStepIconColor: kWhite,
        unreachedStepBackgroundColor: kGreyText,
        activeStepBackgroundColor: kPrimaryColor,
        activeStepTextColor: kPrimaryColor,
        finishedStepTextColor: kPrimaryColor,
        finishedStepBackgroundColor: kPrimaryColor,
        showLoadingAnimation: currentStep != StepStatus.dropOff,
        steps: const [
          EasyStep(
            icon: Icon(Icons.check, size: 20, color: kWhite),
            title: 'Pick up',
          ),
          EasyStep(
            icon: Icon(Icons.check, size: 20, color: kWhite),
            title: 'On the Way',
          ),
          EasyStep(
            icon: Icon(Icons.check, size: 20, color: kWhite),
            title: 'Drop off',
          ),
        ],
      ),
    );
  }
}
