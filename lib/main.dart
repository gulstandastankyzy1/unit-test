import 'package:flutter/material.dart';
import 'score_calculator.dart';

void main() {
  runApp(const MaterialApp(home: UnitTestDemoScreen()));
}

class UnitTestDemoScreen extends StatefulWidget {
  const UnitTestDemoScreen({super.key});

  @override
  State<UnitTestDemoScreen> createState() => _UnitTestDemoScreenState();
}

class _UnitTestDemoScreenState extends State<UnitTestDemoScreen> {
  final ScoreCalculator _calculator = const ScoreCalculator(basePoints: 10);
  int _added = 0;
  String? _errorMessage;

  void _add(int value) {
    setState(() {
      try {
        _added = _calculator.addPoints(value);
        _errorMessage = null;
      } on ArgumentError catch (e) {
        _errorMessage = e.message?.toString() ?? 'Некорректное значение';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final grade = _calculator.gradeForScore(_added);

    return Scaffold(
      appBar: AppBar(title: const Text('Основы Unit тестирования')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Итоговый счёт: $_added', style: const TextStyle(fontSize: 20)),
            const SizedBox(height: 8),
            Text('Оценка: $grade', style: const TextStyle(fontSize: 16)),
            if (_errorMessage != null) ...[
              const SizedBox(height: 8),
              Text(
                _errorMessage!,
                style: const TextStyle(color: Colors.red),
              ),
            ],
            const SizedBox(height: 20),
            Wrap(
              spacing: 8,
              children: [
                ElevatedButton(
                  onPressed: () => _add(15),
                  child: const Text('+15'),
                ),
                ElevatedButton(
                  onPressed: () => _add(70),
                  child: const Text('+70'),
                ),
                OutlinedButton(
                  onPressed: () => _add(-3),
                  child: const Text('-3 (ошибка)'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}