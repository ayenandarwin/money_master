import 'package:flutter/material.dart';

class SummaryIncomeExpandWidget extends StatelessWidget {
  const SummaryIncomeExpandWidget({super.key, required this.icon, this.title, this.amount});

  final Widget icon;
  final String? title;
  final String? amount;

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Row(
        children: [
          Padding(padding: const EdgeInsets.symmetric(horizontal: 5.0), child: icon),
          Column(
            children: [
              Text(title ?? "", style: TextStyle(color: Colors.white)),
              Text(amount ?? "0", style: TextStyle(color: Colors.white)),
            ],
          ),
        ],
      ),
    );
  }
}
