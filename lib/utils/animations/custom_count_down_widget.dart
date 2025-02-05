import 'dart:async';
import 'package:flutter/material.dart';

class CustomCountDownWidget extends StatefulWidget {
  final String startTime; // Format: "HH:MM:SS"

  const CustomCountDownWidget({Key? key, required this.startTime})
      : super(key: key);

  @override
  _CustomCountDownWidgetState createState() => _CustomCountDownWidgetState();
}

class _CustomCountDownWidgetState extends State<CustomCountDownWidget> {
  late Duration _remainingTime;
  late Timer _timer;

  @override
  void initState() {
    super.initState();
    _remainingTime = _calculateDifference(widget.startTime);
    _startTimer();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        _remainingTime = _calculateDifference(widget.startTime);
      });
    });
  }

  Duration _calculateDifference(String startTime) {
    final now = DateTime.now();
    final startDateTime = DateTime(
      now.year,
      now.month,
      now.day,
      int.parse(startTime.split(":")[0]),
      int.parse(startTime.split(":")[1]),
      int.parse(startTime.split(":")[2]),
    );

    return now.difference(startDateTime);
  }

  String _formatDuration(Duration duration) {
    int hours = duration.inHours;
    int minutes = duration.inMinutes.remainder(60);
    int seconds = duration.inSeconds.remainder(60);

    if (hours > 0) {
      return "${_twoDigits(hours)}h ${_twoDigits(minutes)}m";
    } else {
      return "${_twoDigits(minutes)}m ${_twoDigits(seconds)}s";
    }
  }

  String _twoDigits(int n) => n.toString().padLeft(2, '0');

  @override
  Widget build(BuildContext context) {
    return Text(
      _formatDuration(_remainingTime),
      style: const TextStyle(
          fontSize: 10, fontWeight: FontWeight.bold, color: Colors.black),
    );
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }
}
