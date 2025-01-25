import 'package:animate_do/animate_do.dart';
import 'package:bizkit/core/routes/routes.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/intl/intl_date_formater.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:table_calendar/table_calendar.dart';

class CalendarWidget extends StatefulWidget {
  const CalendarWidget({Key? key}) : super(key: key);

  @override
  _CalendarWidgetState createState() => _CalendarWidgetState();
}

class _CalendarWidgetState extends State<CalendarWidget> {
  late final ValueNotifier<List<Event>> _selectedEvents;
  CalendarFormat _calendarFormat = CalendarFormat.month;
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;

  @override
  void initState() {
    super.initState();
    _selectedDay = _focusedDay;
    _selectedEvents = ValueNotifier(_getEventsForDay(_selectedDay!));
  }

  @override
  void dispose() {
    _selectedEvents.dispose();
    super.dispose();
  }

  List<Event> _getEventsForDay(DateTime day) {
    if (day.day == 5) {
      return [const Event('Event 1', userProfileDummy)];
    }
    if (day.day == 10) {
      return [const Event('Event 2', demoPerosnImgPeltandpell)];
    }
    if (day.day == 18) {
      return [const Event('Event 3', dummyPersonImage)];
    }
    return [];
  }

  void _onDaySelected(DateTime selectedDay, DateTime focusedDay) {
    if (!isSameDay(_selectedDay, selectedDay)) {
      setState(() {
        _selectedDay = selectedDay;
        _focusedDay = focusedDay;
        _selectedEvents.value = _getEventsForDay(selectedDay);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            DateTimeFormater.getMonthFull(_focusedDay.month),
            style: Theme.of(context)
                .textTheme
                .displaySmall
                ?.copyWith(fontSize: 14.sp),
          ),
          adjustHieght(5.h),
          Card(
            elevation: 0,
            child: SizedBox(
              child: FadeIn(
                animate: true,
                child: TableCalendar<Event>(
                  rowHeight: 45,
                  availableGestures: AvailableGestures.horizontalSwipe,
                  daysOfWeekHeight: 30.h,
                  daysOfWeekStyle: const DaysOfWeekStyle(
                      weekendStyle: TextStyle(
                          fontSize: 13,
                          color: kblack,
                          fontWeight: FontWeight.normal),
                      weekdayStyle: TextStyle(
                          fontSize: 13,
                          color: kblack,
                          fontWeight: FontWeight.normal)),
                  headerVisible: false,
                  firstDay: DateTime.utc(2024, 1, 1),
                  lastDay: DateTime.utc(2090, 12, 31),
                  focusedDay: _focusedDay,
                  selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
                  calendarFormat: _calendarFormat,
                  eventLoader: _getEventsForDay,
                  startingDayOfWeek: StartingDayOfWeek.monday,
                  calendarStyle: const CalendarStyle(
                      cellMargin: EdgeInsets.all(20),
                      holidayTextStyle: TextStyle(color: kred),
                      outsideDaysVisible: false,
                      isTodayHighlighted: true),
                  onDaySelected: _onDaySelected,
                  onFormatChanged: (format) {
                    if (_calendarFormat != format) {
                      setState(() {
                        _calendarFormat = format;
                      });
                    }
                  },
                  onPageChanged: (focusedDay) {
                    _focusedDay = focusedDay;
                  },
                  calendarBuilders: CalendarBuilders(
                    defaultBuilder: (context, day, focusedDay) {
                      return _buildCalendarCell(day, _getEventsForDay(day));
                    },
                    selectedBuilder: (context, day, focusedDay) {
                      return _buildCalendarCell(day, _getEventsForDay(day),
                          isSelected: true);
                    },
                    todayBuilder: (context, day, focusedDay) {
                      return _buildCalendarCell(day, _getEventsForDay(day),
                          isToday: true);
                    },
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCalendarCell(DateTime day, List<Event> events,
      {bool isSelected = false, bool isToday = false}) {
    return Container(
      margin: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: isSelected ? kneon : (isToday ? kneon : null),
        shape: BoxShape.circle,
      ),
      child: Stack(
        children: [
          Center(
            child: Text(
              '${day.day}',
              style: Theme.of(context)
                  .textTheme
                  .displaySmall
                  ?.copyWith(fontSize: 13.sp),
            ),
          ),
          if (events.isNotEmpty)
            Positioned(
              bottom: 5,
              right: 1,
              child: GestureDetector(
                onTap: () {
                  GoRouter.of(context).pushNamed(
                    Routes.attendenceEmployeeLeaveView,
                  );
                },
                child: CircleAvatar(
                  radius: 15,
                  backgroundColor: Colors.transparent,
                  backgroundImage: AssetImage(events.first.imageUrl),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class Event {
  final String title;
  final String imageUrl;

  const Event(this.title, this.imageUrl);
}
