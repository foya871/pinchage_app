// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/cupertino.dart';

import '../../my_income/dialog/select_date_dialog.dart';

class CupertinoDateTimeSelector extends StatefulWidget {
  final DateTime initialDateTime;
  final ValueChanged<DateTime> onDateTimeChanged;
  final double itemHeight;
  final DateTimeStyle style;
  final List<String> units;
  final DateTime? minDateTime;
  final DateTime? maxDateTime;

  CupertinoDateTimeSelector({
    Key? key,
    required this.initialDateTime,
    required this.onDateTimeChanged,
    this.itemHeight = 32,
    this.style = DateTimeStyle.yearMonthDayHM,
    this.units = const ["年", "月", "日", "", ""],
    DateTime? minDateTime,
    DateTime? maxDateTime,
  })  : minDateTime = minDateTime ?? DateTime(1970),
        maxDateTime = maxDateTime ?? DateTime(2100);

  @override
  State<CupertinoDateTimeSelector> createState() =>
      _CupertinoDateTimeSelectorState();
}

class _CupertinoDateTimeSelectorState extends State<CupertinoDateTimeSelector> {
  late int selectedYear;
  late int selectedMonth;
  late int selectedDay;
  late int selectedHour;
  late int selectedMinute;

  late List<int> years;
  late List<int> months;
  List<int> days = [];
  late List<int> hours;
  late List<int> minutes;

  @override
  void initState() {
    super.initState();
    final dt = widget.initialDateTime;
    selectedYear = dt.year;
    selectedMonth = dt.month;
    selectedDay = dt.day;
    selectedHour = dt.hour;
    selectedMinute = dt.minute;

    // 构建年份范围
    years = List.generate(
      widget.maxDateTime!.year - widget.minDateTime!.year + 1,
      (index) => widget.minDateTime!.year + index,
    );
    // 月份始终 1-12
    months = List.generate(12, (index) => index + 1).where((m) {
      final y = selectedYear;
      final date = DateTime(y, m);
      return !(date.isBefore(
              DateTime(widget.minDateTime!.year, widget.minDateTime!.month)) ||
          date.isAfter(
              DateTime(widget.maxDateTime!.year, widget.maxDateTime!.month)));
    }).toList();
    hours = List.generate(24, (index) => index);
    minutes = List.generate(60, (index) => index);
    _adjustDayList();
  }

  void _adjustDayList() {
    final maxDay = DateTime(selectedYear, selectedMonth + 1, 0).day;
    days = List.generate(maxDay, (index) => index + 1);
    if (selectedDay > maxDay) selectedDay = maxDay;
    // 限制最小和最大日期
    final current = DateTime(selectedYear, selectedMonth, selectedDay);
    if (current.isBefore(widget.minDateTime!)) {
      selectedDay = widget.minDateTime!.day;
      selectedMonth = widget.minDateTime!.month;
      selectedYear = widget.minDateTime!.year;
    } else if (current.isAfter(widget.maxDateTime!)) {
      selectedDay = widget.maxDateTime!.day;
      selectedMonth = widget.maxDateTime!.month;
      selectedYear = widget.maxDateTime!.year;
    }
  }

  void _notifyChange() {
    final newDateTime = DateTime(
      selectedYear,
      selectedMonth,
      selectedDay,
      selectedHour,
      selectedMinute,
    );
    // 边界检查
    final bounded = newDateTime.isBefore(widget.minDateTime!)
        ? widget.minDateTime
        : newDateTime.isAfter(widget.maxDateTime!)
            ? widget.maxDateTime
            : newDateTime;
    widget.onDateTimeChanged(bounded!);
  }

  Widget _buildPicker(List<int> items, String unit, int selectedValue,
      ValueChanged<int> onSelected) {
    return Expanded(
      child: CupertinoPicker(
        scrollController: FixedExtentScrollController(
            initialItem: items.indexOf(selectedValue)),
        itemExtent: widget.itemHeight,
        onSelectedItemChanged: (index) {
          onSelected(items[index]);
          _notifyChange();
        },
        children:
            items.map((item) => Center(child: Text('$item$unit'))).toList(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _buildPicker(years, widget.units[0], selectedYear, (val) {
          setState(() {
            selectedYear = val;
            _adjustDayList();
          });
        }),
        _buildPicker(months, widget.units[1], selectedMonth, (val) {
          setState(() {
            selectedMonth = val;
            _adjustDayList();
          });
        }),
        if (widget.style == DateTimeStyle.yearMonthDay ||
            widget.style == DateTimeStyle.yearMonthDayHM)
          _buildPicker(days, widget.units[2], selectedDay, (val) {
            setState(() => selectedDay = val);
          }),
        if (widget.style == DateTimeStyle.yearMonthDayHM)
          _buildPicker(hours, widget.units[3], selectedHour, (val) {
            setState(() => selectedHour = val);
          }),
        if (widget.style == DateTimeStyle.yearMonthDayHM)
          _buildPicker(minutes, widget.units[4], selectedMinute, (val) {
            setState(() => selectedMinute = val);
          }),
      ],
    );
  }
}
