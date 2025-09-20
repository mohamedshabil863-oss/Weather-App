


import 'package:weather_app/core/extensions/extension.dart';
import 'package:weather_app/imports_bindings.dart';

class DatePickerWidget extends StatefulWidget {
  const DatePickerWidget({required this.selectedDate, required this.onDateSelected, this.startTime, this.endTime, super.key});

  final DateTime selectedDate;
  final ValueChanged<DateTime> onDateSelected;
  final DateTime? startTime;
  final DateTime? endTime;

  @override
  DatePickerWidgetState createState() => DatePickerWidgetState();
}

class DatePickerWidgetState extends State<DatePickerWidget> {
  late DateTime _selectedDate;
  late DateTime _currentDate;
  bool _showMonths = false;
  bool _showYears = false;
  final ScrollController _yearScrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    final pureDateTime = DateTime(widget.selectedDate.year, widget.selectedDate.month, widget.selectedDate.day);
    _selectedDate = pureDateTime;
    _currentDate = pureDateTime;
  }

  @override
  void dispose() {
    _yearScrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Navigation buttons for month selection
          if (!_showMonths && !_showYears)
            Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.keyboard_arrow_left_rounded, color: Color(0xff666666)),
                  onPressed: () {
                    setState(() {
                      if (_showMonths) {
                        _currentDate = DateTime(_currentDate.year - 1, _currentDate.month);
                      } else {
                        _currentDate = DateTime(_currentDate.year, _currentDate.month - 1);
                      }
                    });
                  },
                ),
                const Spacer(),
                GestureDetector(
                  onTap: () {
                    setState(() {
                      _showMonths = !_showMonths; // Toggle view
                    });
                  },
                  child: Text(_showMonths ? '${_currentDate.year}' : _getMonthName(_currentDate.month), style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Color(0xff333333))),
                ),
                if (!_showMonths)
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        _showYears = !_showYears; // Toggle view
                      });
                    },
                    child: Text(' ${_currentDate.year}', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Color(0xff333333))),
                  ),
                const Spacer(),
                IconButton(
                  icon: const Icon(Icons.keyboard_arrow_right_rounded, color: Color(0xff666666)),
                  onPressed: () {
                    setState(() {
                      if (_showMonths) {
                        _currentDate = DateTime(_currentDate.year + 1, _currentDate.month);
                      } else {
                        _currentDate = DateTime(_currentDate.year, _currentDate.month + 1);
                      }
                    });
                  },
                ),
              ],
            ),
          if (!_showYears) const SizedBox(height: 16),
          if (!_showYears && !_showMonths) _buildDayNames(),
          if (!_showYears) const SizedBox(height: 8),
          if (_showYears) _buildYearGrid(),
          if (_showMonths) _buildMonthGrid(),
          if (!_showMonths && !_showYears) _buildDateGrid(),
        ],
      ),
    );
  }

  Widget _buildDayNames() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children:
          ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'].map((day) {
            return Flexible(
              child: SizedBox(width: double.maxFinite, child: Text(day, textAlign: TextAlign.center, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w400, color: Colors.grey))),
            );
          }).toList(),
    );
  }

  Widget _buildDateGrid() {
    final firstDayOfCurrentMonth = DateTime(_currentDate.year, _currentDate.month);
    final firstDayOfCurrentMonthWeekday = firstDayOfCurrentMonth.weekday;
    final lastDayOfCurrentMonth = DateTime(_currentDate.year, _currentDate.month + 1).subtract(const Duration(days: 1)).day;
    final lastDayOfPreviousMonth = firstDayOfCurrentMonth.subtract(const Duration(days: 1)).day;

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 7, crossAxisSpacing: 4, mainAxisSpacing: 4),
      itemCount: 42, // 7 columns * 6 rows
      itemBuilder: (context, index) {
        int date;
        var isCurrentMonthDate = false;
        var isDisabled = false;
        var selected = false;

        if (index < firstDayOfCurrentMonthWeekday) {
          date = lastDayOfPreviousMonth - firstDayOfCurrentMonthWeekday + index + 1;
        } else if (index >= lastDayOfCurrentMonth + firstDayOfCurrentMonthWeekday) {
          date = index - lastDayOfCurrentMonth - firstDayOfCurrentMonthWeekday + 1;
        } else {
          isCurrentMonthDate = true;
          date = index - firstDayOfCurrentMonthWeekday + 1;
          final currentDate = DateTime(_currentDate.year, _currentDate.month, date);

          if (widget.startTime != null && currentDate.isBefore(widget.startTime!)) {
            isDisabled = true;
          } else if (widget.endTime != null && currentDate.isAfter(widget.endTime!)) {
            isDisabled = true;
          }

          selected = currentDate == _selectedDate;
        }

        return InkWell(
          onTap: () {
            if (isCurrentMonthDate && !isDisabled) {
              setState(() {
                _selectedDate = DateTime(_currentDate.year, _currentDate.month, date);
                widget.onDateSelected(_selectedDate);
              });
            }
          },
          child: Container(
            alignment: Alignment.center,
            decoration: BoxDecoration(color: selected ? const Color(0xffECE0FD) : Colors.transparent, borderRadius: BorderRadius.circular(8)),
            child: Text(
              '$date',
              style: TextStyle(
                fontSize: 16,
                color:
                    isDisabled
                        ? const Color(0xffC2B8CC)
                        : isCurrentMonthDate
                        ? const Color(0xff666666)
                        : const Color(0xffC2B8CC),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildMonthGrid() {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3, // Number of items in a row
        crossAxisSpacing: 8, // Space between columns
        mainAxisSpacing: 8, // Space between rows
        childAspectRatio: 1.5, // Width-to-height ratio of each child
      ),
      itemCount: 12,
      itemBuilder: (context, index) {
        return InkWell(
          onTap: () {
            setState(() {
              _showMonths = false;
              _currentDate = DateTime(_currentDate.year, index + 1);
            });
          },
          child: Container(
            alignment: Alignment.center,
            decoration: BoxDecoration(color: _currentDate.month == index + 1 ? const Color(0xffECE0FD) : Colors.transparent, borderRadius: BorderRadius.circular(8)),
            child: Text(_getMonthName(index + 1), style: AppStyles.text14Px.w400.dark),
          ),
        );
      },
    );
  }

  ///* Build year grid
  Widget _buildYearGrid() {
    final currentYear = DateTime.now().year;
    final startYear = currentYear - 150; // Show 100 years before current year
    final endYear = currentYear + 150; // Show 100 years after current year
    final itemCount = endYear - startYear + 1;
    var tileHeight = 50.0;
    if (_showYears) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final selectedYearRow = (_currentDate.year - startYear) ~/ 3;
        final offset = selectedYearRow * tileHeight;
        _yearScrollController.animateTo(offset, duration: Duration(milliseconds: (offset / 3).ceil()), curve: Curves.linear); // Assuming each year item has a height of 50.0
      });
    }
    return ConstrainedBox(
      constraints: const BoxConstraints(maxHeight: 400, maxWidth: double.maxFinite),
      child: GridView.builder(
        controller: _yearScrollController,
        shrinkWrap: true,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3, // Number of items in a row
          childAspectRatio: (context.width / context.height) * 3, // Width-to-height ratio of each child
        ),
        itemCount: itemCount,
        itemBuilder: (context, index) {
          final year = startYear + index;
          return LayoutBuilder(
            builder: (context, constrains) {
              tileHeight = constrains.maxHeight;
              return InkWell(
                onTap: () {
                  setState(() {
                    _currentDate = DateTime(year, _currentDate.month);
                    _showYears = false; // Go back to month view after year selection
                  });
                },
                child: Container(
                  alignment: Alignment.center,
                  decoration: BoxDecoration(color: _currentDate.year == year ? const Color(0xffECE0FD) : Colors.transparent, borderRadius: BorderRadius.circular(8)),
                  child: Text('$year', style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w400)),
                ),
              );
            },
          );
        },
      ),
    );
  }

  String _getMonthName(int month) {
    const monthNames = ['January', 'February', 'March', 'April', 'May', 'June', 'July', 'August', 'September', 'October', 'November', 'December'];
    return monthNames[month - 1];
  }
}
