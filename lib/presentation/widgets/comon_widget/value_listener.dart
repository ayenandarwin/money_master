import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class ValueListener extends StatelessWidget {
  final ValueListenable<dynamic> valueListenable;
  final Widget Function(dynamic) child;

  const ValueListener({required this.valueListenable, required this.child, super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: valueListenable,
      builder: (context, value, _) {
        return child(value);
      },
    );
  }
}
