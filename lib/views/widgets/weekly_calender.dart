import 'package:appointment_booking/constants/all_colors.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:bounce/bounce.dart';
import 'package:appointment_booking/views/widgets/text_widget.dart';
import 'package:appointment_booking/views/widgets/custom_animated_column.dart';

class WeeklyCalendar extends StatefulWidget {
  final Function(DateTime) onDateSelected;
  final DateTime? selectedDate;

  const WeeklyCalendar({
    super.key,
    required this.onDateSelected,
    this.selectedDate,
  });

  @override
  State<WeeklyCalendar> createState() => _WeeklyCalendarState();
}

class _WeeklyCalendarState extends State<WeeklyCalendar> {
  late DateTime selectedDate;
  late DateTime visibleMonth;

  final PageController _monthController = PageController(
    initialPage: baseMonthIndex,
  );

  final ScrollController _dayScrollController = ScrollController();

  static const int baseMonthIndex = 1200;

  int currentMonthIndex = baseMonthIndex;

  @override
  void initState() {
    super.initState();

    final now = widget.selectedDate ?? DateTime.now();

    selectedDate = now;
    visibleMonth = DateTime(now.year, now.month, 1);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _centerSelectedDay(selectedDate);
    });
  }

  /// ================= MONTH CALC =================
  DateTime getMonthFromIndex(int index) {
    final diff = index - baseMonthIndex;
    final base = DateTime(DateTime.now().year, DateTime.now().month, 1);
    return DateTime(base.year, base.month + diff, 1);
  }

  List<DateTime> getMonthDays(DateTime month) {
    final lastDay = DateTime(month.year, month.month + 1, 0);

    return List.generate(
      lastDay.day,
      (i) => DateTime(month.year, month.month, i + 1),
    );
  }

  /// ================= DATE SELECT =================
  void onDateSelected(DateTime date) {
    setState(() {
      selectedDate = date;
    });

    widget.onDateSelected(date);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _centerSelectedDay(date);
    });
  }

  /// ================= CENTER DAY =================
  void _centerSelectedDay(DateTime date) {
    if (!_dayScrollController.hasClients) return;

    const itemWidth = 63.0;
    final index = date.day - 1;

    final targetOffset =
        (index * itemWidth) -
        (MediaQuery.of(context).size.width / 2) +
        itemWidth;

    _dayScrollController.animateTo(
      targetOffset.clamp(0.0, _dayScrollController.position.maxScrollExtent),
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
  }

  /// ================= MONTH NAVIGATION =================
  void changeMonth(int step) {
    currentMonthIndex += step;

    _monthController.animateToPage(
      currentMonthIndex,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedColumn(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// ================= HEADER =================
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            TextWidget(text: "Appointments", size: 18, weight: FontWeight.bold),

            Row(
              children: [
                /// PREV MONTH
                IconButton(
                  icon: const Icon(Icons.chevron_left),
                  onPressed: () => changeMonth(-1),
                ),

                /// MONTH TITLE (USES visibleMonth)
                TextWidget(
                  text: DateFormat('MMMM yyyy').format(visibleMonth),
                  size: 16,
                  color: Colors.blue,
                  weight: FontWeight.w600,
                ),

                /// NEXT MONTH
                IconButton(
                  icon: const Icon(Icons.chevron_right),
                  onPressed: () => changeMonth(1),
                ),
              ],
            ),
          ],
        ),

        const SizedBox(height: 12),

        /// ================= MONTH VIEW =================
        SizedBox(
          height: 90,
          child: PageView.builder(
            controller: _monthController,
            onPageChanged: (index) {
              currentMonthIndex = index;

              setState(() {
                visibleMonth = getMonthFromIndex(index);
              });
            },
            itemBuilder: (context, index) {
              final month = getMonthFromIndex(index);
              final days = getMonthDays(month);

              return _buildDays(days);
            },
          ),
        ),
      ],
    );
  }

  /// ================= DAYS STRIP =================
  
  Widget _buildDays(List<DateTime> days) {
    return ListView.builder(
      controller: _dayScrollController,
      physics: const BouncingScrollPhysics(),
      scrollDirection: Axis.horizontal,
      itemCount: days.length,
      itemBuilder: (context, index) {
        final date = days[index];

        final isSelected = DateUtils.isSameDay(date, selectedDate);
        final isToday = DateUtils.isSameDay(date, DateTime.now());

        return Padding(
          padding: const EdgeInsets.only(right: 8),
          child: Bounce(
            onTap: () => onDateSelected(date),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              width: 55,
              decoration: BoxDecoration(
                color: isSelected
                    ? kPrimaryColor
                    : isToday
                    ? kPrimaryColor.withOpacity(0.2)
                    : kWhite,
                borderRadius: BorderRadius.circular(10),
                border: isToday && !isSelected
                    ? Border.all(color: Colors.blue)
                    : Border.all(color: kBorderColor),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TextWidget(
                    text: DateFormat('EEE').format(date).toUpperCase(),
                    size: 12,
                    color: isSelected ? Colors.white : Colors.grey,
                  ),
                  const SizedBox(height: 4),
                  TextWidget(
                    text: date.day.toString(),
                    size: 16,
                    weight: FontWeight.bold,
                    color: isSelected ? Colors.white : Colors.black,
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
