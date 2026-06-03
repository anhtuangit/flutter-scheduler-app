import 'package:flutter/material.dart';
import 'dart:async';
import 'dart:math';

class ClockWidget extends StatefulWidget {
  const ClockWidget({Key? key}) : super(key: key);

  @override
  State<ClockWidget> createState() => _ClockWidgetState();
}

class _ClockWidgetState extends State<ClockWidget> {
  late Timer _timer;
  late DateTime _currentTime;

  @override
  void initState() {
    super.initState();
    _currentTime = DateTime.now();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      setState(() {
        _currentTime = DateTime.now();
      });
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final hours = _currentTime.hour.toString().padLeft(2, '0');
    final minutes = _currentTime.minute.toString().padLeft(2, '0');
    final seconds = _currentTime.second.toString().padLeft(2, '0');

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.blue.shade200,
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.blue.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'Current Time',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: Colors.grey.shade600,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildTimeUnit(hours, context),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Text(
                  ':',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
                ),
              ),
              _buildTimeUnit(minutes, context),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Text(
                  ':',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
                ),
              ),
              _buildTimeUnit(seconds, context),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTimeUnit(String value, BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: Colors.blue.shade200,
        ),
      ),
      child: Text(
        value,
        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
          fontWeight: FontWeight.bold,
          color: Colors.blue,
          fontFamily: 'monospace',
        ),
      ),
    );
  }
}

class ClockAnalog extends StatefulWidget {
  const ClockAnalog({Key? key}) : super(key: key);

  @override
  State<ClockAnalog> createState() => _ClockAnalogState();
}

class _ClockAnalogState extends State<ClockAnalog> {
  late Timer _timer;
  late DateTime _currentTime;

  @override
  void initState() {
    super.initState();
    _currentTime = DateTime.now();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      setState(() {
        _currentTime = DateTime.now();
      });
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: ClockPainter(_currentTime),
      size: const Size(200, 200),
    );
  }
}

class ClockPainter extends CustomPainter {
  final DateTime dateTime;

  ClockPainter(this.dateTime);

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    // Draw clock circle
    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..color = Colors.blue.shade50
        ..style = PaintingStyle.fill,
    );

    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..color = Colors.blue.shade400
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3,
    );

    // Draw clock markers
    for (int i = 0; i < 12; i++) {
      final angle = (i * 30 - 90) * 3.14159 / 180;
      final startX = center.dx + (radius - 20) * (cos(angle));
      final startY = center.dy + (radius - 20) * (sin(angle));
      final endX = center.dx + (radius - 10) * (cos(angle));
      final endY = center.dy + (radius - 10) * (sin(angle));

      canvas.drawLine(
        Offset(startX, startY),
        Offset(endX, endY),
        Paint()
          ..color = Colors.blue.shade900
          ..strokeWidth = 2,
      );
    }

    // Draw hour hand
    final hourAngle = ((dateTime.hour % 12) + dateTime.minute / 60) * 30;
    _drawHand(
      canvas,
      center,
      hourAngle,
      radius * 0.5,
      Colors.blue.shade900,
      4,
    );

    // Draw minute hand
    final minuteAngle = (dateTime.minute + dateTime.second / 60) * 6;
    _drawHand(
      canvas,
      center,
      minuteAngle,
      radius * 0.7,
      Colors.blue.shade700,
      3,
    );

    // Draw second hand
    final secondAngle = dateTime.second * 6;
    _drawHand(
      canvas,
      center,
        secondAngle.toDouble(),
      radius * 0.8,
      Colors.red,
      2,
    );

    // Draw center dot
    canvas.drawCircle(
      center,
      5,
      Paint()
        ..color = Colors.blue.shade900
        ..style = PaintingStyle.fill,
    );
  }

  void _drawHand(
      Canvas canvas,
      Offset center,
      double angle,
      double length,
      Color color,
      double width,
      ) {
    final angleRad = (angle - 90) * 3.14159 / 180;
    final endX = center.dx + length * cos(angleRad);
    final endY = center.dy + length * sin(angleRad);

    canvas.drawLine(
      center,
      Offset(endX, endY),
      Paint()
        ..color = color
        ..strokeWidth = width
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(ClockPainter oldDelegate) => true;
}
