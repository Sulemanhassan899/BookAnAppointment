import 'package:flutter/material.dart';
import 'package:appointment_booking/constants/all_colors.dart';
import 'package:appointment_booking/views/widgets/text_widget.dart';
import 'package:syncfusion_flutter_calendar/calendar.dart';

class CustomCalendarWidget extends StatelessWidget {
  final CalendarController calendarController;
  final Function(CalendarTapDetails) onTap;

  const CustomCalendarWidget({
    super.key,
    required this.calendarController,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SfCalendar(
      controller: calendarController,
      view: CalendarView.month,
      selectionDecoration: BoxDecoration(
        borderRadius: const BorderRadius.all(Radius.circular(10)),
        shape: BoxShape.rectangle,
      ),
      headerStyle: CalendarHeaderStyle(
        textAlign: TextAlign.center,
        textStyle: TextStyle(
          color: kPrimaryColor,
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
      ),
      viewHeaderStyle: ViewHeaderStyle(
        dayTextStyle: TextStyle(
          color: kGreyColor,
          fontSize: 11,
          fontWeight: FontWeight.w400,
        ),
      ),
      monthCellBuilder: (BuildContext context, MonthCellDetails details) {
        bool isSelected =
            calendarController.selectedDate?.day == details.date.day &&
            calendarController.selectedDate?.month == details.date.month &&
            calendarController.selectedDate?.year == details.date.year;

        // Check if this is a trailing date (4-10)
        bool isTrailingDate = details.date.day >= 4 && details.date.day <= 10;

        return Container(
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: isSelected
                ? kPrimaryColor
                : isTrailingDate
                ? kPrimaryColor.withOpacity(0.2)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
          ),
          child: TextWidget(
            text: details.date.day.toString(),
            size: 14,
            weight: FontWeight.w600,
            color: isSelected
                ? Colors.white
                : isTrailingDate
                ? kPrimaryColor
                : null,
          ),
        );
      },
      onTap: onTap,
    );
  }
}
