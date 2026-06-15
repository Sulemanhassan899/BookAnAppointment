import 'package:bounce/bounce.dart';
import 'package:appointment_booking/constants/app_fonts.dart';
import 'package:flutter/material.dart';
import 'package:appointment_booking/constants/all_colors.dart';
import 'package:appointment_booking/generated/assets.dart';
import 'package:appointment_booking/views/widgets/common_image_view_widget.dart';
import 'package:appointment_booking/views/widgets/text_widget.dart';
import 'package:gap/gap.dart';
import 'package:intl/intl.dart';

class MonthlyCalendar extends StatefulWidget {
  const MonthlyCalendar({
    super.key,
    required this.selectedDate,
    required this.onDateSelected,
    this.backgroundColor = Colors.white,
    this.headerBackgroundColor = kPrimaryColor,
    this.selectedDayBackgroundColor = kPrimaryColor,
    this.selectedDayTextColor = Colors.white,
    this.dayTextColor = kBlack,
    this.weekdayTextColor = kBlack,
  });

  final DateTime selectedDate;
  final Function(DateTime) onDateSelected;
  final Color backgroundColor;
  final Color headerBackgroundColor;
  final Color selectedDayBackgroundColor;
  final Color selectedDayTextColor;
  final Color dayTextColor;
  final Color weekdayTextColor;

  @override
  _MonthlyCalendarState createState() => _MonthlyCalendarState();
}

class _MonthlyCalendarState extends State<MonthlyCalendar> {
  late DateTime _currentMonth;
  late DateTime _selectedDate;
  final List<String> _weekdays = ['S', 'M', 'T', 'W', 'T', 'F', 'S'];

  @override
  void initState() {
    super.initState();
    _selectedDate = widget.selectedDate;
    _currentMonth = DateTime(_selectedDate.year, _selectedDate.month, 1);
  }

  void _previousMonth() {
    setState(() {
      _currentMonth = DateTime(_currentMonth.year, _currentMonth.month - 1, 1);
    });
  }

  void _nextMonth() {
    setState(() {
      _currentMonth = DateTime(_currentMonth.year, _currentMonth.month + 1, 1);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Container(
        decoration: BoxDecoration(
          color: widget.backgroundColor,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildHeader(),
            _buildWeekdayHeader(),
            _buildCalendarGrid(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 16, horizontal: 12),
      decoration: BoxDecoration(
        color: widget.headerBackgroundColor,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(12),
          topRight: Radius.circular(12),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Bounce(
            duration: Duration(milliseconds: 100),
            onTap: _previousMonth,
            child: Container(
              padding: EdgeInsets.all(5),

              decoration: BoxDecoration(
                color: kWhite,
                borderRadius: BorderRadius.circular(6),
              ),
              child: Icon(Icons.arrow_back, size: 24, color: kPrimaryColor),
            ),
          ),
          TextWidget(
            text: DateFormat('MMMM yyyy').format(_currentMonth),
            size: 20,
            // fontFamily: AppFonts.Poppins,
            weight: FontWeight.w600,
            color: Colors.white,
          ),
          Bounce(
            duration: Duration(milliseconds: 100),
            onTap: _nextMonth,
            child: Container(
              padding: EdgeInsets.all(5),

              decoration: BoxDecoration(
                color: kWhite,
                borderRadius: BorderRadius.circular(6),
              ),
              child: Icon(Icons.arrow_forward, size: 24, color: kPrimaryColor),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWeekdayHeader() {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: _weekdays.map((day) {
          return SizedBox(
            width: 32,
            child: Center(
              child: TextWidget(
                text: day,
                size: 14,
                // fontFamily: AppFonts.Poppins,
                color: kPrimaryColor,
                weight: FontWeight.w600,
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildCalendarGrid() {
    // First day of the month
    final DateTime firstDay = DateTime(
      _currentMonth.year,
      _currentMonth.month,
      1,
    );

    // Calculate how many empty cells before the first day of the month
    int firstWeekdayOfMonth = firstDay.weekday % 7; // 0-6 where 0 is Sunday

    // Calculate the number of days in the month
    final DateTime nextMonth = DateTime(
      _currentMonth.year,
      _currentMonth.month + 1,
      1,
    );
    final int daysInMonth = nextMonth.difference(firstDay).inDays;

    // Build calendar days
    List<Widget> calendarDays = [];

    // Add empty cells for days before the first day of the month
    for (int i = 0; i < firstWeekdayOfMonth; i++) {
      calendarDays.add(SizedBox(width: 32));
    }

    // Add cells for each day of the month
    for (int day = 1; day <= daysInMonth; day++) {
      final DateTime currentDate = DateTime(
        _currentMonth.year,
        _currentMonth.month,
        day,
      );
      final bool isSelected =
          currentDate.year == _selectedDate.year &&
          currentDate.month == _selectedDate.month &&
          currentDate.day == _selectedDate.day;

      calendarDays.add(
        GestureDetector(
          onTap: () {
            setState(() {
              _selectedDate = currentDate;
            });
            widget.onDateSelected(currentDate);
          },
          child: Container(
            height: 32,
            width: 32,
            decoration: BoxDecoration(
              color: isSelected ? widget.selectedDayBackgroundColor : kWhite,
              borderRadius: BorderRadius.circular(6),
              border: Border.all(
                color: isSelected
                    ? widget.selectedDayBackgroundColor
                    : kTransperentColor,
              ),
            ),
            child: Center(
              child: TextWidget(
                text: day.toString(),
                size: 14,
                // fontFamily: AppFonts.Poppins,
                weight: FontWeight.w600,
                color: isSelected
                    ? widget.selectedDayTextColor
                    : widget.dayTextColor,
              ),
            ),
          ),
        ),
      );
    }

    // Calculate rows needed for the grid
    int totalCells = firstWeekdayOfMonth + daysInMonth;
    int rowCount = (totalCells / 7).ceil();

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      child: Column(
        children: List.generate(rowCount, (rowIndex) {
          return Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(7, (colIndex) {
              final index = rowIndex * 7 + colIndex;
              if (index < calendarDays.length) {
                return calendarDays[index];
              } else {
                return SizedBox(width: 32);
              }
            }),
          );
        }),
      ),
    );
  }
}

// Usage example:
void showMonthlyCalendar(BuildContext context) {
  DateTime selectedDate = DateTime.now();

  showDialog(
    context: context,
    builder: (BuildContext context) {
      return MonthlyCalendar(
        selectedDate: selectedDate,
        onDateSelected: (date) {
          selectedDate = date;
        },
        headerBackgroundColor: kPrimaryColor,
        selectedDayBackgroundColor: kPrimaryColor,
      );
    },
  );
}

class MonthlyCalendar2 extends StatefulWidget {
  const MonthlyCalendar2({
    super.key,
    required this.selectedDate,
    required this.onDateSelected,
    this.backgroundColor = Colors.white,
    this.headerBackgroundColor = kPrimaryColor,
    this.selectedDayBackgroundColor = kPrimaryColor,
    this.selectedDayTextColor = Colors.white,
    this.dayTextColor = kBlack,
    this.weekdayTextColor = kBlack,
  });

  final DateTime selectedDate;
  final Function(DateTime) onDateSelected;
  final Color backgroundColor;
  final Color headerBackgroundColor;
  final Color selectedDayBackgroundColor;
  final Color selectedDayTextColor;
  final Color dayTextColor;
  final Color weekdayTextColor;

  @override
  _MonthlyCalendar2State createState() => _MonthlyCalendar2State();
}

class _MonthlyCalendar2State extends State<MonthlyCalendar2> {
  late DateTime _currentMonth;
  late DateTime _selectedDate;
  final List<String> _weekdays = [
    'Sun',
    'Mon',
    'Tue',
    'Wed',
    'Thru',
    'Fri',
    'Sat',
  ];

  @override
  void initState() {
    super.initState();
    _selectedDate = widget.selectedDate;
    _currentMonth = DateTime(_selectedDate.year, _selectedDate.month, 1);
  }

  void _previousMonth() {
    setState(() {
      _currentMonth = DateTime(_currentMonth.year, _currentMonth.month - 1, 1);
    });
  }

  void _nextMonth() {
    setState(() {
      _currentMonth = DateTime(_currentMonth.year, _currentMonth.month + 1, 1);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: widget.backgroundColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildHeader(),
          Gap(16),
          Row(
            spacing: 10,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              // Selected date container
              Expanded(
                child: Container(
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: kBorderColor, width: 1),
                  ),
                  child: TextWidget(
                    text: DateFormat('MMM d, yyyy').format(_selectedDate),
                    size: 16,
                    color: kSubText,
                    weight: FontWeight.w500,
                  ),
                ),
              ),
              // Today container
              Expanded(
                child: Container(
                  padding: EdgeInsets.all(12),

                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: kBorderColor, width: 1),
                  ),
                  child: TextWidget(
                    text: 'Today',
                    size: 16,
                    color: kSubText,
                    weight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          Gap(10),
          _buildWeekdayHeader(),
          _buildCalendarGrid(),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Bounce(
          duration: Duration(milliseconds: 100),
          onTap: _previousMonth,
          child: Icon(Icons.arrow_back_ios_new, color: kPrimaryColor, size: 24),
        ),
        TextWidget(
          text: DateFormat('MMMM yyyy').format(_currentMonth),
          size: 16,
          weight: FontWeight.w800,
          color: kPrimaryColor,
        ),
        Bounce(
          duration: Duration(milliseconds: 100),
          onTap: _nextMonth,
          child: Icon(
            Icons.arrow_forward_ios_rounded,
            color: kPrimaryColor,
            size: 24,
          ),
        ),
      ],
    );
  }

  Widget _buildWeekdayHeader() {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: _weekdays.map((day) {
          return SizedBox(
            width: 32,
            child: Center(
              child: TextWidget(
                text: day,
                size: 14,

                // fontFamily: AppFonts.Poppins,
                color: kSubText,
                weight: FontWeight.w500,
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildCalendarGrid() {
    // First day of the month
    final DateTime firstDay = DateTime(
      _currentMonth.year,
      _currentMonth.month,
      1,
    );

    // Calculate how many empty cells before the first day of the month
    int firstWeekdayOfMonth = firstDay.weekday % 7; // 0-6 where 0 is Sunday

    // Calculate the number of days in the month
    final DateTime nextMonth = DateTime(
      _currentMonth.year,
      _currentMonth.month + 1,
      1,
    );
    final int daysInMonth = nextMonth.difference(firstDay).inDays;

    // Build calendar days
    List<Widget> calendarDays = [];

    // Add empty cells for days before the first day of the month
    for (int i = 0; i < firstWeekdayOfMonth; i++) {
      calendarDays.add(SizedBox(width: 32));
    }

    // Add cells for each day of the month
    for (int day = 1; day <= daysInMonth; day++) {
      final DateTime currentDate = DateTime(
        _currentMonth.year,
        _currentMonth.month,
        day,
      );
      final bool isSelected =
          currentDate.year == _selectedDate.year &&
          currentDate.month == _selectedDate.month &&
          currentDate.day == _selectedDate.day;

      calendarDays.add(
        GestureDetector(
          onTap: () {
            setState(() {
              _selectedDate = currentDate;
            });
            widget.onDateSelected(currentDate);
          },
          child: Container(
            height: 25,
            width: 25,
            margin: EdgeInsets.only(top: 5, bottom: 5),
            decoration: BoxDecoration(
              color: isSelected ? widget.selectedDayBackgroundColor : kWhite,
              borderRadius: BorderRadius.circular(25),
              border: Border.all(
                color: isSelected
                    ? widget.selectedDayBackgroundColor
                    : kTransperentColor,
              ),
            ),
            child: Center(
              child: TextWidget(
                text: day.toString(),
                size: 14,
                // fontFamily: AppFonts.Poppins,
                weight: FontWeight.w600,
                color: isSelected
                    ? widget.selectedDayTextColor
                    : widget.dayTextColor,
              ),
            ),
          ),
        ),
      );
    }

    // Calculate rows needed for the grid
    int totalCells = firstWeekdayOfMonth + daysInMonth;
    int rowCount = (totalCells / 7).ceil();

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      child: Column(
        children: List.generate(rowCount, (rowIndex) {
          return Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(7, (colIndex) {
              final index = rowIndex * 7 + colIndex;
              if (index < calendarDays.length) {
                return calendarDays[index];
              } else {
                return SizedBox(width: 32);
              }
            }),
          );
        }),
      ),
    );
  }
}


