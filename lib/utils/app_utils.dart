import 'package:flutter/material.dart';

class AppUtils {
  static showSnackBar(String message, StatusColor? status, context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Center(
            child: Text(
              message,
              style: TextStyle(fontSize: 14, color: status == StatusColor.warning ? Colors.black : Colors.white),
            )),
        backgroundColor: statusColor(status),
      ),
    );
  }

  static Color statusColor(StatusColor? status) {
    return switch (status) { StatusColor.warning => Colors.orange, StatusColor.error => Colors.red, _ => Colors.green };
  }

  static Future<void> emptyDialog(BuildContext context, Widget content, [bool dismiss = true]) async {
    showDialog(
      context: context,
      barrierDismissible: dismiss,
      builder: (context) {
        return Center(
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
            child: content,
          ),
        );
      },
    );
  }
}

enum StatusColor { warning, error, success }

Future<dynamic> navigateTo(BuildContext context, screen) {
  return Navigator.push(context, MaterialPageRoute(builder: (context) => screen));
}

Future<dynamic> navigateToPushRemoveUntil(BuildContext context, screen) {
  return Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(builder: (context) => screen), (route) => false);
  //MaterialPageRoute(builder: (context) => screen));
}
