import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class TransferItemWidget extends StatelessWidget {
  const TransferItemWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.35,
      child: Consumer(
        builder: (context, transactionRef, child) {
          return Text("Transfer");
        },
      ),
    );
  }
}