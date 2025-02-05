import 'package:bizkit/module/attendence/application/presentation/screens/home/widgets/clock_time/clock_time_widget.dart';
import 'package:flutter/material.dart';

class ClockTimeDynamic extends StatelessWidget {
  const ClockTimeDynamic({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child:
            ClockInCard(time: "10:55",),// Change this to see the clock update
      ),
    );
  }
}
