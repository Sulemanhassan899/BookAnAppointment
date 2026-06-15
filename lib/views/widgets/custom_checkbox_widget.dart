import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:appointment_booking/constants/all_colors.dart';
import 'package:appointment_booking/views/widgets/custom_animated_row.dart';
import 'package:appointment_booking/views/widgets/text_widget.dart';

class CustomCheckbox extends StatefulWidget {
  final String? text;
  final String? text2;

  final Color? textcolor;
  final Function(bool) onChanged;

  const CustomCheckbox({
    super.key,
    this.text,
    this.text2,

    required this.onChanged,
    this.textcolor,
  });

  @override
  _CustomCheckboxState createState() => _CustomCheckboxState();
}

class _CustomCheckboxState extends State<CustomCheckbox> {
  bool _isChecked = false;

  @override
  Widget build(BuildContext context) {
    return Bounce(
      onTap: () {
        setState(() {
          _isChecked = !_isChecked;
        });
        widget.onChanged(_isChecked);
      },
      child: AnimatedRow(
        children: [
          Container(
            width: 20,
            height: 20,
            decoration: BoxDecoration(
              //  shape: BoxShape.rectangle,
              borderRadius: BorderRadius.circular(4),
              color: _isChecked ? kPrimaryColor : kWhite,
              border: Border.all(
                color: _isChecked ? kPrimaryColor : kBorderColor,
                width: 1,
              ),
            ),
            child: _isChecked
                ? Icon(Icons.check, color: kWhite, size: 16)
                : null,
          ),
          SizedBox(width: 10),
          Flexible(
            child: AnimatedRow(
              spacing: 4,
              children: [
                TextWidget(
                  text: widget.text ?? '',
                  letterSpacing: 0,
                  size: 12,
                  color: kSubText,
                  weight: FontWeight.w700,
                ),
                MyGradeintText(
                  text: widget.text2 ?? '',
                  size: 14,

                  letterSpacing: 0,
                  weight: FontWeight.w700,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class CustomCheckbox2 extends StatefulWidget {
  final String? text;
  final String? text2;

  final Color? textcolor;
  final Function(bool) onChanged;

  const CustomCheckbox2({
    super.key,
    this.text,
    this.text2,

    required this.onChanged,
    this.textcolor,
  });

  @override
  State<CustomCheckbox2> createState() => _CustomCheckbox2State();
}

class _CustomCheckbox2State extends State<CustomCheckbox2> {
  bool _isChecked = false;

  @override
  Widget build(BuildContext context) {
    return Bounce(
      onTap: () {
        setState(() {
          _isChecked = !_isChecked;
        });
        widget.onChanged(_isChecked);
      },
      child: AnimatedRow(
        children: [
          Container(
            width: 20,
            height: 20,
            decoration: BoxDecoration(
              //  shape: BoxShape.rectangle,
              borderRadius: BorderRadius.circular(4),
              color: _isChecked ? kPrimaryColor : kWhite,
              border: Border.all(
                color: _isChecked ? kPrimaryColor : kBorderColor,
                width: 1,
              ),
            ),
            child: _isChecked
                ? Icon(Icons.check, color: kWhite, size: 16)
                : null,
          ),
          SizedBox(width: 8),
          Flexible(
            child: AnimatedRow(
              spacing: 4,
              children: [
                TextWidget(
                  text: widget.text ?? '',
                  size: 12,
                  letterSpacing: 0,
                  color: kSubText,
                  weight: FontWeight.w400,
                ),
                MyGradeintText(
                  text: widget.text2 ?? '',
                  size: 14,
                  letterSpacing: 0,

                  weight: FontWeight.w700,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class CustomCheckboxPurple extends StatefulWidget {
  final String? text;
  final String? text2;

  final Color? textcolor;
  final Function(bool) onChanged;

  const CustomCheckboxPurple({
    super.key,
    this.text,
    this.text2,

    required this.onChanged,
    this.textcolor,
  });

  @override
  State<CustomCheckboxPurple> createState() => _CustomCheckboxPurpleState();
}

class _CustomCheckboxPurpleState extends State<CustomCheckboxPurple> {
  bool _isChecked = false;

  @override
  Widget build(BuildContext context) {
    return Bounce(
      onTap: () {
        setState(() {
          _isChecked = !_isChecked;
        });
        widget.onChanged(_isChecked);
      },
      child: AnimatedRow(
        children: [
          Container(
            width: 20,
            height: 20,
            decoration: BoxDecoration(
              shape: BoxShape.rectangle,
              borderRadius: BorderRadius.circular(25),
              color: _isChecked ? kPrimaryColor : kWhite,
              border: Border.all(
                color: _isChecked ? kPrimaryColor : Color(0xFF6853EB),
                width: 1,
              ),
            ),
            child: _isChecked
                ? Icon(Icons.check, color: kWhite, size: 10)
                : null,
          ),
          SizedBox(width: 10),
          Flexible(
            child: AnimatedRow(
              spacing: 10,
              children: [
                TextWidget(
                  text: widget.text ?? '',

                  letterSpacing: 0,
                  size: 12,
                  paddingLeft: 6,

                  weight: FontWeight.w500,
                ),
                MyGradeintText(
                  text: widget.text2 ?? '',
                  size: 14,
                  letterSpacing: 0,
                  weight: FontWeight.w700,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class CustomCheckbox3 extends StatefulWidget {
  final String? text;
  final String? text2;

  final Color? textcolor;
  final Function(bool) onChanged;

  const CustomCheckbox3({
    super.key,
    this.text,
    this.text2,

    required this.onChanged,
    this.textcolor,
  });

  @override
  _CustomCheckbox3State createState() => _CustomCheckbox3State();
}

class _CustomCheckbox3State extends State<CustomCheckbox3> {
  bool _isChecked = false;

  @override
  Widget build(BuildContext context) {
    return Bounce(
      onTap: () {
        setState(() {
          _isChecked = !_isChecked;
        });
        widget.onChanged(_isChecked);
      },
      child: AnimatedRow(
        children: [
          Container(
            width: 20,
            height: 20,
            decoration: BoxDecoration(
              shape: BoxShape.rectangle,
              borderRadius: BorderRadius.circular(25),
              color: _isChecked ? kPrimaryColor : kWhite,
              border: Border.all(
                color: _isChecked ? kPrimaryColor : kBorderColor,
                width: 1,
              ),
            ),
            child: _isChecked
                ? Icon(Icons.check, color: kWhite, size: 10)
                : null,
          ),
          SizedBox(width: 10),
          Flexible(
            child: AnimatedRow(
              spacing: 4,
              children: [
                TextWidget(
                  text: widget.text ?? '',

                  letterSpacing: 0,
                  size: 12,

                  weight: FontWeight.w500,
                ),
                MyGradeintText(
                  text: widget.text2 ?? '',
                  size: 14,
                  letterSpacing: 0,
                  weight: FontWeight.w700,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
