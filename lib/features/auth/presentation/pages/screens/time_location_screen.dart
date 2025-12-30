// import 'package:flutter/material.dart';
// import 'package:table_calendar/table_calendar.dart';
// import 'package:intl/intl.dart'; // For date formatting

// class LocationTimeScreen extends StatefulWidget {
//   const LocationTimeScreen({Key? key}) : super(key: key);

//   @override
//   _LocationTimeScreenState createState() => _LocationTimeScreenState();
// }

// class _LocationTimeScreenState extends State<LocationTimeScreen> {
//   DateTime _focusedDay = DateTime.now();
//   DateTime? _selectedDay;
//   CalendarFormat _calendarFormat = CalendarFormat.month;

//   // State variables to hold selected dates and times
//   DateTime? _pickupDate;
//   TimeOfDay? _pickupTime;
//   DateTime? _returnDate;
//   TimeOfDay? _returnTime;

//   final DateFormat _dateFormat = DateFormat('dd MMM yyyy'); // Date formatter

//   @override
//   void initState() {
//     super.initState();
//     _selectedDay = _focusedDay;
//     // Initialize with selected day or today
//     _pickupDate = _selectedDay;
//     _returnDate = _selectedDay;
//     _pickupTime = TimeOfDay.now();
//     _returnTime = TimeOfDay.now().replacing(
//       hour: TimeOfDay.now().hour + 1,
//     ); // Example: Return 1 hour later
//   }

//   // Helper for Date/Time rows moved inside State class
//   Widget _buildDateTimeRow(
//     String title,
//     DateTime? selectedDate,
//     TimeOfDay? selectedTime,
//     // Functions to update the state
//     Function(DateTime) onDatePicked,
//     Function(TimeOfDay) onTimePicked,
//   ) {
//     String displayDate = selectedDate != null
//         ? _dateFormat.format(selectedDate)
//         : 'Select Date';
//     String displayTime = selectedTime != null
//         ? selectedTime.format(context)
//         : 'Select Time';

//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
//         const SizedBox(height: 8),
//         Row(
//           children: [
//             Expanded(
//               child: InkWell(
//                 // Make it tappable for Date
//                 onTap: () async {
//                   DateTime? pickedDate = await showDatePicker(
//                     context: context,
//                     initialDate: selectedDate ?? DateTime.now(),
//                     firstDate: DateTime.now().subtract(
//                       const Duration(days: 30),
//                     ), // Allow picking from past month
//                     lastDate: DateTime.now().add(
//                       const Duration(days: 365 * 2),
//                     ), // Allow picking up to 2 years ahead
//                   );
//                   if (pickedDate != null && pickedDate != selectedDate) {
//                     setState(() {
//                       onDatePicked(pickedDate); // Call the update function
//                     });
//                   }
//                 },
//                 child: Container(
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: 12,
//                     vertical: 10,
//                   ),
//                   decoration: BoxDecoration(
//                     color: Colors.grey[100],
//                     borderRadius: BorderRadius.circular(10),
//                     border: Border.all(color: Colors.grey[300]!),
//                   ),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Text(displayDate),
//                       const Icon(
//                         Icons.calendar_today,
//                         size: 18,
//                         color: Colors.grey,
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//             const SizedBox(width: 10),
//             Expanded(
//               child: InkWell(
//                 // Make it tappable for Time
//                 onTap: () async {
//                   TimeOfDay? pickedTime = await showTimePicker(
//                     context: context,
//                     initialTime: selectedTime ?? TimeOfDay.now(),
//                   );
//                   if (pickedTime != null && pickedTime != selectedTime) {
//                     setState(() {
//                       onTimePicked(pickedTime); // Call the update function
//                     });
//                   }
//                 },
//                 child: Container(
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: 12,
//                     vertical: 10,
//                   ),
//                   decoration: BoxDecoration(
//                     color: Colors.grey[100],
//                     borderRadius: BorderRadius.circular(10),
//                     border: Border.all(color: Colors.grey[300]!),
//                   ),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Text(displayTime),
//                       const Icon(
//                         Icons.access_time,
//                         size: 18,
//                         color: Colors.grey,
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ],
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         elevation: 1,
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back, color: Colors.black54),
//           onPressed: () => Navigator.of(context).pop(),
//         ),
//         title: const Text(
//           'Location and Time',
//           style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold),
//         ),
//         centerTitle: true,
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(20.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.stretch,
//           children: [
//             // Placeholder for Stepper (Keep as is for now)
//             const Center(
//               child: Padding(
//                 padding: EdgeInsets.symmetric(vertical: 20.0),
//                 child: Text(
//                   '[Stepper Indicator Placeholder]',
//                   style: TextStyle(fontSize: 16, color: Colors.grey),
//                 ),
//               ),
//             ),
//             const SizedBox(height: 10), // Reduced space
//             // --- Functional Calendar ---
//             TableCalendar(
//               firstDay: DateTime.utc(2020, 1, 1), // Example start date
//               lastDay: DateTime.utc(2030, 12, 31), // Example end date
//               focusedDay: _focusedDay,
//               selectedDayPredicate: (day) {
//                 // Use `selectedDayPredicate` to determine which day is currently selected.
//                 return isSameDay(_selectedDay, day);
//               },
//               onDaySelected: (selectedDay, focusedDay) {
//                 if (!isSameDay(_selectedDay, selectedDay)) {
//                   // Call `setState()` when updating the selected day
//                   setState(() {
//                     _selectedDay = selectedDay;
//                     _focusedDay = focusedDay; // update `_focusedDay` as well
//                     // Optionally update pickup/return date if they haven't been set yet
//                     if (_pickupDate == null) _pickupDate = selectedDay;
//                     if (_returnDate == null ||
//                         _returnDate!.isBefore(selectedDay))
//                       _returnDate = selectedDay;
//                   });
//                 }
//               },
//               calendarFormat: _calendarFormat,
//               onFormatChanged: (format) {
//                 if (_calendarFormat != format) {
//                   // Call `setState()` when updating calendar format
//                   setState(() {
//                     _calendarFormat = format;
//                   });
//                 }
//               },
//               onPageChanged: (focusedDay) {
//                 // Update the focused day when page changes
//                 setState(() {
//                   // Call setState to rebuild header
//                   _focusedDay = focusedDay;
//                 });
//               },
//               // Customize header style for month navigation
//               headerStyle: HeaderStyle(
//                 titleCentered: true,
//                 formatButtonVisible: false, // Hide format button (Month/Week)
//                 titleTextStyle: const TextStyle(
//                   fontSize: 18,
//                   fontWeight: FontWeight.bold,
//                 ),
//                 leftChevronIcon: const Icon(
//                   Icons.arrow_back_ios,
//                   size: 18,
//                   color: Colors.grey,
//                 ),
//                 rightChevronIcon: const Icon(
//                   Icons.arrow_forward_ios,
//                   size: 18,
//                   color: Colors.grey,
//                 ),
//               ),
//               calendarStyle: CalendarStyle(
//                 todayDecoration: BoxDecoration(
//                   color: Colors.blue.shade100, // Light blue for today
//                   shape: BoxShape.circle,
//                 ),
//                 selectedDecoration: BoxDecoration(
//                   color: Colors.blue.shade700, // Dark blue for selected
//                   shape: BoxShape.circle,
//                 ),
//                 // Style for the text of selected day
//                 selectedTextStyle: const TextStyle(color: Colors.white),
//                 // Style for the text of today
//                 todayTextStyle: const TextStyle(color: Colors.black87),
//               ),
//               daysOfWeekStyle: const DaysOfWeekStyle(
//                 // Style for Sun, Mon, Tue etc.
//                 weekdayStyle: TextStyle(fontWeight: FontWeight.bold),
//                 weekendStyle: TextStyle(
//                   fontWeight: FontWeight.bold,
//                   color: Colors.red,
//                 ), // Example for weekends
//               ),
//             ),

//             // --- End Calendar ---
//             const SizedBox(height: 30),

//             // Select Time Section
//             const Text(
//               'Select Time',
//               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//             ),
//             const SizedBox(height: 15),

//             // Pick Up Row (Uses helper method with state update functions)
//             _buildDateTimeRow(
//               'Pick Up Date and Time',
//               _pickupDate,
//               _pickupTime,
//               (newDate) => _pickupDate = newDate,
//               (newTime) => _pickupTime = newTime,
//             ),
//             const SizedBox(height: 15),

//             // Return Row (Uses helper method with state update functions)
//             _buildDateTimeRow(
//               'Return Date and Time',
//               _returnDate,
//               _returnTime,
//               (newDate) => _returnDate = newDate,
//               (newTime) => _returnTime = newTime,
//             ),
//             const SizedBox(height: 40),
//           ],
//         ),
//       ),
//       // Confirm Button (Stays at the bottom)
//       bottomNavigationBar: Padding(
//         padding: EdgeInsets.fromLTRB(
//           20,
//           10,
//           20,
//           bottomSafeAreaPadding + 10,
//         ), // Add safe area padding
//         child: ElevatedButton(
//           onPressed: () {
//             // Confirm action - You can now use _pickupDate, _pickupTime etc.
//             print("Pickup: $_pickupDate $_pickupTime");
//             print("Return: $_returnDate $_returnTime");
//             Navigator.of(context).pop(); // Go back
//           },
//           style: ElevatedButton.styleFrom(
//             backgroundColor: Colors.blue.shade700, // Blue button
//             padding: const EdgeInsets.symmetric(vertical: 15),
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(15),
//             ),
//             minimumSize: const Size(double.infinity, 50), // Full width
//           ),
//           child: const Text(
//             'Confirm',
//             style: TextStyle(
//               fontSize: 16,
//               color: Colors.white,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
// import 'package:flutter/material.dart';
// import 'package:table_calendar/table_calendar.dart';
// import 'package:intl/intl.dart'; // For date formatting

// class LocationTimeScreen extends StatefulWidget {
//   const LocationTimeScreen({Key? key}) : super(key: key);

//   @override
//   _LocationTimeScreenState createState() => _LocationTimeScreenState();
// }

// class _LocationTimeScreenState extends State<LocationTimeScreen> {
//   DateTime _focusedDay = DateTime.now();
//   DateTime? _selectedDay;
//   CalendarFormat _calendarFormat = CalendarFormat.month;
//   DateTime? _pickupDate;
//   TimeOfDay? _pickupTime;
//   DateTime? _returnDate;
//   TimeOfDay? _returnTime;

//   final DateFormat _dateFormat = DateFormat('dd MMM yyyy'); 

//   @override
//   void initState() {
//     super.initState();
//     _selectedDay = _focusedDay;
//     _pickupDate = _selectedDay;
//     _returnDate = _selectedDay;
//     _pickupTime = TimeOfDay.now();
//     _returnTime = TimeOfDay.now().replacing(
//       hour: (TimeOfDay.now().hour + 1) % 24,
//     ); 
//   }

//   Widget _buildDateTimeRow(
//     String title,
//     DateTime? selectedDate,
//     TimeOfDay? selectedTime,
//     Function(DateTime) onDatePicked,
//     Function(TimeOfDay) onTimePicked,
//   ) {
//     String displayDate = selectedDate != null
//         ? _dateFormat.format(selectedDate)
//         : 'Select Date';
//     String displayTime = selectedTime != null
//         ? selectedTime.format(context)
//         : 'Select Time';

//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
//         const SizedBox(height: 8),
//         Row(
//           children: [
//             Expanded(
//               child: InkWell(
//                 onTap: () async {
//                   DateTime? pickedDate = await showDatePicker(
//                     context: context,
//                     initialDate: selectedDate ?? DateTime.now(),
//                     firstDate: DateTime.now().subtract(
//                       const Duration(days: 30),
//                     ),
//                     lastDate: DateTime.now().add(const Duration(days: 365 * 2)),
//                   );
//                   if (pickedDate != null && pickedDate != selectedDate) {
//                     setState(() {
//                       onDatePicked(pickedDate);
//                     });
//                   }
//                 },
//                 child: Container(
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: 12,
//                     vertical: 10,
//                   ),
//                   decoration: BoxDecoration(
//                     color: Colors.grey[100],
//                     borderRadius: BorderRadius.circular(10),
//                     border: Border.all(color: Colors.grey[300]!),
//                   ),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Text(displayDate),
//                       const Icon(
//                         Icons.calendar_today,
//                         size: 18,
//                         color: Colors.grey,
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//             const SizedBox(width: 10),
//             Expanded(
//               child: InkWell(
//                 onTap: () async {
//                   TimeOfDay? pickedTime = await showTimePicker(
//                     context: context,
//                     initialTime: selectedTime ?? TimeOfDay.now(),
//                   );
//                   if (pickedTime != null && pickedTime != selectedTime) {
//                     setState(() {
//                       onTimePicked(pickedTime);
//                     });
//                   }
//                 },
//                 child: Container(
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: 12,
//                     vertical: 10,
//                   ),
//                   decoration: BoxDecoration(
//                     color: Colors.grey[100],
//                     borderRadius: BorderRadius.circular(10),
//                     border: Border.all(color: Colors.grey[300]!),
//                   ),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Text(displayTime),
//                       const Icon(
//                         Icons.access_time,
//                         size: 18,
//                         color: Colors.grey,
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ],
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     final double bottomSafeAreaPadding = MediaQuery.of(context).padding.bottom;

//     return Scaffold(
//       appBar: AppBar(
//         elevation: 1,
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back, color: Colors.black54),
//           onPressed: () => Navigator.of(context).pop(),
//         ),
//         title: const Text(
//           'Location and Time',
//           style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold),
//         ),
//         centerTitle: true,
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(20.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.stretch,
//           children: [
//             const Center(
//               child: Padding(
//                 padding: EdgeInsets.symmetric(vertical: 20.0),
//                 child: Text(
//                   '[Stepper Indicator Placeholder]',
//                   style: TextStyle(fontSize: 16, color: Colors.grey),
//                 ),
//               ),
//             ),
//             const SizedBox(height: 10),
//             TableCalendar(
//               firstDay: DateTime.utc(2020, 1, 1),
//               lastDay: DateTime.utc(2030, 12, 31),
//               focusedDay: _focusedDay,
//               selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
//               onDaySelected: (selectedDay, focusedDay) {
//                 if (!isSameDay(_selectedDay, selectedDay)) {
//                   setState(() {
//                     _selectedDay = selectedDay;
//                     _focusedDay = focusedDay;
//                     if (_pickupDate == null) _pickupDate = selectedDay;
//                     if (_returnDate == null ||
//                         _returnDate!.isBefore(selectedDay)) {
//                       _returnDate = selectedDay;
//                     }
//                   });
//                 }
//               },
//               calendarFormat: _calendarFormat,
//               onFormatChanged: (format) {
//                 if (_calendarFormat != format) {
//                   setState(() {
//                     _calendarFormat = format;
//                   });
//                 }
//               },
//               onPageChanged: (focusedDay) {
//                 setState(() {
//                   _focusedDay = focusedDay;
//                 });
//               },
//               headerStyle: HeaderStyle(
//                 titleCentered: true,
//                 formatButtonVisible: false,
//                 titleTextStyle: const TextStyle(
//                   fontSize: 18,
//                   fontWeight: FontWeight.bold,
//                 ),
//                 leftChevronIcon: const Icon(
//                   Icons.arrow_back_ios,
//                   size: 18,
//                   color: Colors.grey,
//                 ),
//                 rightChevronIcon: const Icon(
//                   Icons.arrow_forward_ios,
//                   size: 18,
//                   color: Colors.grey,
//                 ),
//               ),
//               calendarStyle: CalendarStyle(
//                 todayDecoration: BoxDecoration(
//                   color: Colors.blue.shade100,
//                   shape: BoxShape.circle,
//                 ),
//                 selectedDecoration: BoxDecoration(
//                   color: Colors.blue.shade700,
//                   shape: BoxShape.circle,
//                 ),
//                 selectedTextStyle: const TextStyle(color: Colors.white),
//                 todayTextStyle: const TextStyle(color: Colors.black87),
//               ),
//               daysOfWeekStyle: const DaysOfWeekStyle(
//                 weekdayStyle: TextStyle(fontWeight: FontWeight.bold),
//                 weekendStyle: TextStyle(
//                   fontWeight: FontWeight.bold,
//                   color: Colors.red,
//                 ),
//               ),
//             ),

//             const SizedBox(height: 30),

//             const Text(
//               'Select Time',
//               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//             ),
//             const SizedBox(height: 15),

//             _buildDateTimeRow(
//               'Pick Up Date and Time',
//               _pickupDate,
//               _pickupTime,
//               (newDate) => _pickupDate = newDate,
//               (newTime) => _pickupTime = newTime,
//             ),
//             const SizedBox(height: 15),

//             _buildDateTimeRow(
//               'Return Date and Time',
//               _returnDate,
//               _returnTime,
//               (newDate) => _returnDate = newDate,
//               (newTime) => _returnTime = newTime,
//             ),
//             const SizedBox(height: 40),
//           ],
//         ),
//       ),
//       bottomNavigationBar: Padding(
//         padding: EdgeInsets.fromLTRB(20, 10, 20, bottomSafeAreaPadding + 10),
//         child: ElevatedButton(
//           onPressed: () {
//             print("Pickup: $_pickupDate $_pickupTime");
//             print("Return: $_returnDate $_returnTime");
//             Navigator.of(context).pop();
//           },
//           style: ElevatedButton.styleFrom(
//             backgroundColor: Colors.blue.shade700,
//             padding: const EdgeInsets.symmetric(vertical: 15),
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(15),
//             ),
//             minimumSize: const Size(double.infinity, 50),
//           ),
//           child: const Text(
//             'Confirm',
//             style: TextStyle(
//               fontSize: 16,
//               color: Colors.white,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:intl/intl.dart'; 

import '/features/auth/presentation/theme/color.dart'; // Import your colors.dart

class LocationTimeScreen extends StatefulWidget {
  const LocationTimeScreen({Key? key}) : super(key: key);

  @override
  _LocationTimeScreenState createState() => _LocationTimeScreenState();
}

class _LocationTimeScreenState extends State<LocationTimeScreen> {
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;
  CalendarFormat _calendarFormat = CalendarFormat.month;
  DateTime? _pickupDate;
  TimeOfDay? _pickupTime;
  DateTime? _returnDate;
  TimeOfDay? _returnTime;

  final DateFormat _dateFormat = DateFormat('dd MMM yyyy');

  @override
  void initState() {
    super.initState();
    _selectedDay = _focusedDay;
    _pickupDate = _selectedDay;
    _returnDate = _selectedDay;
    _pickupTime = TimeOfDay.now();
    _returnTime = TimeOfDay.now().replacing(
      hour: (TimeOfDay.now().hour + 1) % 24,
    );
  }

  Widget _buildDateTimeRow(
    String title,
    DateTime? selectedDate,
    TimeOfDay? selectedTime,
    Function(DateTime) onDatePicked,
    Function(TimeOfDay) onTimePicked,
  ) {
    String displayDate = selectedDate != null
        ? _dateFormat.format(selectedDate)
        : 'Select Date';
    String displayTime = selectedTime != null
        ? selectedTime.format(context)
        : 'Select Time';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(fontWeight: FontWeight.w500, color: textColor),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: InkWell(
                onTap: () async {
                  DateTime? pickedDate = await showDatePicker(
                    context: context,
                    initialDate: selectedDate ?? DateTime.now(),
                    firstDate: DateTime.now().subtract(
                      const Duration(days: 30),
                    ),
                    lastDate: DateTime.now().add(const Duration(days: 365 * 2)),
                    builder: (context, child) {
                      return Theme(
                        data: ThemeData.light().copyWith(
                          primaryColor: primaryColor,
                          colorScheme: ColorScheme.light(
                            primary: primaryColor, // Header
                            onPrimary: white, // Text
                            onSurface: textColor, // Day numbers
                          ),
                          dialogBackgroundColor: cream,
                        ),
                        child: child!,
                      );
                    },
                  );
                  if (pickedDate != null && pickedDate != selectedDate) {
                    setState(() => onDatePicked(pickedDate));
                  }
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: creamLight,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: borderColor),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(displayDate, style: TextStyle(color: textColor)),
                      Icon(Icons.calendar_today, size: 18, color: primaryColor),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: InkWell(
                onTap: () async {
                  TimeOfDay? pickedTime = await showTimePicker(
                    context: context,
                    initialTime: selectedTime ?? TimeOfDay.now(),
                    builder: (context, child) {
                      return Theme(
                        data: ThemeData.light().copyWith(
                          colorScheme: ColorScheme.light(
                            primary: primaryColor,
                            onPrimary: white,
                            onSurface: textColor,
                          ),
                        ),
                        child: child!,
                      );
                    },
                  );
                  if (pickedTime != null && pickedTime != selectedTime) {
                    setState(() => onTimePicked(pickedTime));
                  }
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: creamLight,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: borderColor),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(displayTime, style: TextStyle(color: textColor)),
                      Icon(Icons.access_time, size: 18, color: primaryColor),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final double bottomSafeAreaPadding = MediaQuery.of(context).padding.bottom;

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: primaryColor,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: white),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          'Location and Time',
          style: TextStyle(color: white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Center(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 20.0),
                child: Text(
                  '[Stepper Indicator Placeholder]',
                  style: TextStyle(fontSize: 16, color: grey),
                ),
              ),
            ),
            const SizedBox(height: 10),
            TableCalendar(
              firstDay: DateTime.utc(2020, 1, 1),
              lastDay: DateTime.utc(2030, 12, 31),
              focusedDay: _focusedDay,
              selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
              onDaySelected: (selectedDay, focusedDay) {
                if (!isSameDay(_selectedDay, selectedDay)) {
                  setState(() {
                    _selectedDay = selectedDay;
                    _focusedDay = focusedDay;
                    if (_pickupDate == null) _pickupDate = selectedDay;
                    if (_returnDate == null ||
                        _returnDate!.isBefore(selectedDay)) {
                      _returnDate = selectedDay;
                    }
                  });
                }
              },
              calendarFormat: _calendarFormat,
              onFormatChanged: (format) {
                if (_calendarFormat != format) {
                  setState(() => _calendarFormat = format);
                }
              },
              onPageChanged: (focusedDay) =>
                  setState(() => _focusedDay = focusedDay),
              headerStyle: HeaderStyle(
                titleCentered: true,
                formatButtonVisible: false,
                titleTextStyle: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: textColor,
                ),
                leftChevronIcon: Icon(
                  Icons.arrow_back_ios,
                  size: 18,
                  color: primaryColor,
                ),
                rightChevronIcon: Icon(
                  Icons.arrow_forward_ios,
                  size: 18,
                  color: primaryColor,
                ),
              ),
              calendarStyle: CalendarStyle(
                todayDecoration: BoxDecoration(
                  color: creamLight,
                  shape: BoxShape.circle,
                ),
                selectedDecoration: BoxDecoration(
                  color: primaryColor,
                  shape: BoxShape.circle,
                ),
                selectedTextStyle: const TextStyle(color: white),
                todayTextStyle: TextStyle(color: textColor),
                defaultTextStyle: TextStyle(color: textColor),
                weekendTextStyle: TextStyle(
                  color: primaryColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
              daysOfWeekStyle: DaysOfWeekStyle(
                weekdayStyle: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: textColor,
                ),
                weekendStyle: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: primaryColor,
                ),
              ),
            ),
            const SizedBox(height: 30),
            Text(
              'Select Time',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: textColor,
              ),
            ),
            const SizedBox(height: 15),
            _buildDateTimeRow(
              'Pick Up Date and Time',
              _pickupDate,
              _pickupTime,
              (newDate) => _pickupDate = newDate,
              (newTime) => _pickupTime = newTime,
            ),
            const SizedBox(height: 15),
            _buildDateTimeRow(
              'Return Date and Time',
              _returnDate,
              _returnTime,
              (newDate) => _returnDate = newDate,
              (newTime) => _returnTime = newTime,
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.fromLTRB(20, 10, 20, bottomSafeAreaPadding + 10),
        child: ElevatedButton(
          onPressed: () {
            print("Pickup: $_pickupDate $_pickupTime");
            print("Return: $_returnDate $_returnTime");
            Navigator.of(context).pop();
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: primaryColor,
            padding: const EdgeInsets.symmetric(vertical: 15),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            minimumSize: const Size(double.infinity, 50),
          ),
          child: const Text(
            'Confirm',
            style: TextStyle(
              fontSize: 16,
              color: white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
