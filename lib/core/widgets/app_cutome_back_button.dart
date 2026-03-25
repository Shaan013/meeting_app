import 'package:flutter/material.dart';

GestureDetector buildCustomBackButton(BuildContext context) {
  return GestureDetector(
    onTap:()=>Navigator.pop(context),
    child: Container(
      margin: EdgeInsets.all(8),
      decoration: BoxDecoration(
        shape: .circle,
        color: Theme.of(context).colorScheme.outline,
      ),
      child: Icon(Icons.arrow_back),
    ),
  );
}