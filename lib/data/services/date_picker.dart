import 'package:flutter/material.dart';
import "dart:io";
Future<DateTime> datepicker(BuildContext context) async {
  final date =DateTime.now();
  final DateTime? dateTime = await showDatePicker(
    context: context,
    firstDate: DateTime(2026),
    lastDate: DateTime(2030),
    initialDate: DateTime.now(),
  );
  return dateTime ??date;

}
