import 'dart:developer';

import 'package:flutter/material.dart';

class DatePickerWidget extends StatelessWidget {
  final Function(DateTime?)? onPicked;
  final Widget? datePickIcon;

  const DatePickerWidget({this.onPicked, this.datePickIcon, super.key});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: () async {
        final firstDate = DateTime.now().subtract(const Duration(days: 365));
        final lastDate = DateTime.now().add(const Duration(days: 365));
        DateTime? dateTime = await showDatePicker(
          context: context,
          firstDate: firstDate,
          lastDate: lastDate,
          locale: const Locale("en"),
        );
        if (dateTime != null) {
          // var pickedDate = mmdFormat.format(dateTime);
          log("Picked Date ####### : ${dateTime}");
          onPicked?.call(dateTime);
        }
      },
      icon: datePickIcon ?? const Icon(Icons.calendar_month),
    );
  }
}
