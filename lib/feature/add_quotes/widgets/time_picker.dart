import 'package:flutter/material.dart';

Future<TimeOfDay> timePicker(BuildContext context) async {
  TimeOfDay? time = await showTimePicker(
    builder: (context, child) {
      return MediaQuery(
        data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: true),
        child: child!,
      );
    },
    context: context,
    initialTime: TimeOfDay.now(),
  );
  print("time : ${time.toString()}");
  return time ?? TimeOfDay.now();
}
