import 'package:flutter/material.dart';
import 'package:appointment_booking/constants/all_colors.dart';
import 'package:appointment_booking/views/widgets/custom_animated_row.dart';
import 'package:appointment_booking/views/widgets/text_widget.dart';

class SwipeableTabSelector extends StatefulWidget {
  final List<String> options;
  final ValueChanged<int> onChanged;
  final int initialIndex;

  const SwipeableTabSelector({
    super.key,
    required this.options,
    required this.onChanged,
    this.initialIndex = 0,
  });

  @override
  State<SwipeableTabSelector> createState() => _SwipeableTabSelectorState();
}

class _SwipeableTabSelectorState extends State<SwipeableTabSelector> {
  late int _selectedIndex;

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.initialIndex;
  }

  void _onTap(int index) {
    setState(() {
      _selectedIndex = index;
    });
    widget.onChanged(index);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(26),
      ),
      child: AnimatedRow(
        children: List.generate(widget.options.length, (index) {
          return Expanded(
            child: GestureDetector(
              onTap: () => _onTap(index),
              child: AnimatedContainer(
                padding: EdgeInsets.all(10),
                duration: Duration(milliseconds: 200),
                decoration: BoxDecoration(
                  color: _selectedIndex == index
                      ? kPrimaryColor
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(26),
                ),
                child: Center(
                  child: TextWidget(
                    text: widget.options[index],
                    color: _selectedIndex == index
                        ? Colors.white
                        : Colors.black,
                    size: 14,
                    weight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}
