// import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

Widget fullWidthElevatedButton(
  BuildContext context, {
  required Widget child1,
  required VoidCallback? onTap,
}) {
  return Row(
    mainAxisAlignment: .center,
    children: [
      Expanded(
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            padding: EdgeInsets.all(14).r,
            backgroundColor: Theme.of(context).colorScheme.tertiary,
            disabledBackgroundColor: Theme.of(context).colorScheme.outline,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.circular(28),
            ),
          ),
          onPressed: onTap,
          child: child1,
        ),
      ),
    ],
  );
}
