import 'package:flutter/material.dart';

void appShowMyDialog(
  BuildContext context, {
  required String messege,
  required VoidCallback onAgree,
}) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        title: const Text('Confirm Action'),
        content: Text(messege),
        actions: [
          TextButton(
            child: const Text('Cancel'),
            onPressed: () {
              Navigator.of(context).pop();
            },
          ),
          TextButton(
            child: const Text('Confirm'),
            onPressed: () {
              onAgree();
              Navigator.of(context).pop();
            },
          ),
        ],
      );
    },
  );
}
