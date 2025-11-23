import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class DateSelectPage extends StatefulWidget {
  final int activityId;
  final int count; // 인원 수

  const DateSelectPage({
    super.key,
    required this.activityId,
    required this.count,
  });

  @override
  State<DateSelectPage> createState() => _DateSelectPageState();
}

class _DateSelectPageState extends State<DateSelectPage> {
  DateTime? _selectedDate;

  @override
  Widget build(BuildContext context) {
    final today = DateTime.now();

    return Scaffold(
      appBar: AppBar(
        title: const Text('날짜 선택'),
        centerTitle: true,
        backgroundColor: Colors.green.shade700,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text(
              '참여 날짜를 선택해주세요',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),

            // 달력
            CalendarDatePicker(
              firstDate: DateTime(today.year, today.month, today.day),
              lastDate: today.add(const Duration(days: 60)),
              initialDate: today,
              onDateChanged: (value) {
                setState(() {
                  _selectedDate = value;
                });
              },
            ),

            const SizedBox(height: 20),

            // 선택된 날짜 표시
            if (_selectedDate != null)
              Text(
                '선택한 날짜: '
                '${_selectedDate!.year}-${_selectedDate!.month}-${_selectedDate!.day}',
                style: const TextStyle(fontSize: 16),
              ),

            const Spacer(),

            // 다음 단계 버튼
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _selectedDate == null
                  ? null
                  : () {
                      final dateStr = _selectedDate!.toIso8601String();

                      context.push(
                        '/checkout'
                        '?activityId=${widget.activityId}'
                        '&count=${widget.count}'
                        '&date=$dateStr',
                      );
                    },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green.shade700,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: const Text(
                  '결제 화면으로 이동',
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
