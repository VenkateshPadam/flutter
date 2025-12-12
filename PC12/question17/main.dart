
import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Date Range Example',
      debugShowCheckedModeBanner: false,
      home: const DateRangePage(),
    );
  }
}

class DateRangePage extends StatefulWidget {
  const DateRangePage({super.key});

  @override
  State<DateRangePage> createState() => _DateRangePageState();
}

class _DateRangePageState extends State<DateRangePage> {
  DateTime? _startDate;
  DateTime? _endDate; // should be 29 days before start date

  Future<void> _pickStartDate() async {
    final now = DateTime.now();
    final initial = _startDate ?? now;
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(2000),
      lastDate: DateTime(now.year + 1),
    );
    if (picked != null) {
      setState(() {
        _startDate = picked;
        // Compute end date as 29 days ago from start date.
        _endDate = picked.subtract(const Duration(days: 29));
      });
    }
  }

  // Optional: allow user to view the calculated end date in a date picker (read-only).
  Future<void> _showEndDatePicker() async {
    if (_endDate == null) {
      // no start date selected yet
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a start date first')),
      );
      return;
    }
    // We open a date picker but restrict selection to only the computed end date
    // by setting firstDate and lastDate equal to _endDate and initialDate to it.
    await showDatePicker(
      context: context,
      initialDate: _endDate!,
      firstDate: _endDate!,
      lastDate: _endDate!,
    );
  }

  String _format(DateTime? d) {
    if (d == null) return '--';
    return '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Start & End Date (End = Start - 29 days)')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Instruction:', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Text('Pick a start date. The end date will be automatically set to 29 days before the chosen start date.'),
            const SizedBox(height: 20),
            Row(
              children: [
                ElevatedButton.icon(
                  onPressed: _pickStartDate,
                  icon: const Icon(Icons.date_range),
                  label: const Text('Pick Start Date'),
                ),
                const SizedBox(width: 12),
                Text('Start: ${_format(_startDate)}', style: const TextStyle(fontSize: 16)),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                ElevatedButton.icon(
                  onPressed: _showEndDatePicker,
                  icon: const Icon(Icons.calendar_today),
                  label: const Text('View End Date'),
                ),
                const SizedBox(width: 12),
                Text('End: ${_format(_endDate)}', style: const TextStyle(fontSize: 16)),
              ],
            ),
            const SizedBox(height: 24),
            if (_startDate != null && _endDate != null)
              Card(
                color: Colors.blue.shade50,
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Selected Start Date: ${_format(_startDate)}'),
                      Text('Calculated End Date (Start - 29 days): ${_format(_endDate)}'),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
