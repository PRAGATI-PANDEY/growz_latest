import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:intl/intl.dart';

class ReportPage extends StatefulWidget {
  const ReportPage({super.key});

  @override
  State<ReportPage> createState() => _ReportPageState();
}

class _ReportPageState extends State<ReportPage> {
  bool isDateRangeOn = false;
  String selectedOption = 'Today';
  DateTime _focusedDay = DateTime.now();
  DateTime? _rangeStart;
  DateTime? _rangeEnd;

  final List<String> options = ['Monthly', 'Quarterly', 'Yearly'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),
      appBar: AppBar(
        title: const Text("Reports", style: TextStyle(fontWeight: FontWeight.bold)),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(colors: [Color(0xFF6A11CB), Color(0xFF2575FC)]),
          ),
        ),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Download Reports", style: TextStyle(fontWeight: FontWeight.bold,fontSize: 16)),
            const SizedBox(height: 16),
            _buildTopFilterCard(),

            const SizedBox(height: 16),


            if (isDateRangeOn)
              _buildCalendarSection()
            else
              _buildPlaceholder(),
          ],
        ),
      ),
    );
  }

  Widget _buildTopFilterCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF2D2D2D),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [


          const SizedBox(height: 10),
          Row(
            children: options.map((opt) => Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4.0), // Beech mein gap ke liye
                child: _buildOptionTab(opt),
              ),
            )).toList(),
          ),
          const SizedBox(height: 15),
          const Divider(color: Colors.white10),


          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Select Range",
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14),
                  ),

                ],
              ),
              Switch(
                value: isDateRangeOn,
                activeColor: const Color(0xFFD87B4E),
                onChanged: (val) => setState(() => isDateRangeOn = val),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildOptionTab(String title) {
    bool isSelected = selectedOption == title;
    return InkWell(
      onTap: () => setState(() => selectedOption = title),
      child: Container(
        height: 40,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF2575FC) : Colors.white.withOpacity(0.1),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(
          title,
          textAlign: TextAlign.center,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.white70,
            fontSize: 11,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    );
  }

  Widget _buildCalendarSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
      ),
      child: Column(
        children: [

          Row(
            children: [
              _actionBtn("Today", Colors.amber.shade100, Colors.amber.shade900),
              const Spacer(),
              _actionBtn("Clear", Colors.grey.shade100, Colors.black54),
              const SizedBox(width: 8),
              _actionBtn("Apply", const Color(0xFF2575FC), Colors.white),
            ],
          ),
          const SizedBox(height: 15),


          Row(
            children: [
              _dateBox(_rangeStart, "From"),
              const SizedBox(width: 8),
              _dateBox(_rangeEnd, "To"),
            ],
          ),

          const Divider(height: 30),

          TableCalendar(
            firstDay: DateTime.utc(2020, 1, 1),
            lastDay: DateTime.utc(2030, 12, 31),
            focusedDay: _focusedDay,
            rangeStartDay: _rangeStart,
            rangeEndDay: _rangeEnd,
            rangeSelectionMode: RangeSelectionMode.enforced,
            onRangeSelected: (start, end, focused) {
              setState(() {
                _rangeStart = start;
                _rangeEnd = end;
                _focusedDay = focused;
              });
            },
            headerStyle: const HeaderStyle(formatButtonVisible: false, titleCentered: true),
            calendarStyle: CalendarStyle(
              rangeStartDecoration: const BoxDecoration(color: Color(0xFF2575FC), shape: BoxShape.circle),
              rangeEndDecoration: const BoxDecoration(color: Color(0xFF2575FC), shape: BoxShape.circle),
              rangeHighlightColor: const Color(0xFF2575FC).withOpacity(0.1),
            ),
          ),
        ],
      ),
    );
  }

  Widget _actionBtn(String label, Color bg, Color text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(8)),
      child: Text(label, style: TextStyle(color: text, fontWeight: FontWeight.bold, fontSize: 12)),
    );
  }

  Widget _dateBox(DateTime? date, String label) {
    String val = date != null ? DateFormat('MM/dd/yyyy').format(date) : label;
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            const Icon(Icons.calendar_month, size: 16, color: Colors.grey),
            const SizedBox(width: 8),
            Text(val, style: const TextStyle(fontSize: 12, color: Colors.black87)),
          ],
        ),
      ),
    );
  }

  Widget _buildPlaceholder() {
    return Padding(
      padding: const EdgeInsets.only(top: 50),
      child: Opacity(
        opacity: 0.5,
        child: Column(
          children: [
            Icon(Icons.calendar_today_outlined, size: 60, color: Colors.grey[400]),
            const SizedBox(height: 10),
            const Text("Turn on Date Range to see calendar"),
          ],
        ),
      ),
    );
  }
}