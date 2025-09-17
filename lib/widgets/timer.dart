// ignore_for_file: library_private_types_in_public_api, use_key_in_widget_constructors, prefer_const_constructors, prefer_const_constructors_in_immutables
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CountdownTimer extends StatefulWidget {
  final DateTime targetTime;
  final double fontSizeOfTime;
  final double fontSizeOfUnit;
  final double fontSizeOfDOT;

  CountdownTimer({
    required this.targetTime,
    this.fontSizeOfTime = 14.0,
    this.fontSizeOfUnit = 10.0,
    this.fontSizeOfDOT=13
  });

  @override
  _CountdownTimerState createState() => _CountdownTimerState();
}

class _CountdownTimerState extends State<CountdownTimer> {
  late Timer _timer;
  Duration _duration = Duration();

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  void _startTimer() {
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      final now = DateTime.now();
      setState(() {
        _duration = widget.targetTime.difference(now);
      });

      if (_duration.isNegative) {
        _timer.cancel();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildTimeCard(_duration.inDays.toString().padLeft(3, '0'), 'days'.tr),
        SizedBox(
          width: 3,
        ),
        _buildTimeCard(
            (_duration.inHours % 24).toString().padLeft(2, '0'), 'hours'.tr),
        // SizedBox(
        //   width: 3,
        // ),
        Text(
          ':',
          style: TextStyle(fontFamily: 'OleoScript', fontSize: widget.fontSizeOfDOT),
        ),
        SizedBox(
          width: 3,
        ),
        _buildTimeCard(
            (_duration.inMinutes % 60).toString().padLeft(2, '0'), 'min'.tr),
      ],
    );
  }

  Widget _buildTimeCard(String time, String unit) {
    return Column(
      children: [
        Text(
          time,
          style: TextStyle(
            fontSize: widget.fontSizeOfTime,
            fontWeight: FontWeight.w400,
            color: Color(0xff48485c),
            fontFamily: 'OleoScript',
          ),
        ),
        Text(
          unit,
          style: TextStyle(
            fontSize: widget.fontSizeOfUnit,
            color: Colors.grey,
            fontFamily: 'OleoScript',
          ),
        ),
      ],
    );
  }
}
