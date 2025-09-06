import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';

import '../../../domain/models/transaction_summary_data_model.dart';
import '../../../domain/state/api_state.dart';
import '../../../provider/service_providers/service_provider.dart';
import '../../../utils/app_constants.dart';
import '../../screens/income/income_list_page.dart';
import '../comon_widget/transaction_item_widget.dart';

class IncomeItemWidget extends ConsumerWidget {
  const IncomeItemWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Consumer(
      builder: (context, transactionRef, child) {
        final transactionState = transactionRef.watch(transactionProviderService);
        List<Incomes> incomeData = [];
        if (transactionState is SuccessState) {
          incomeData = transactionState.data.incomes ?? [];
          log("Trans UI Success ${incomeData.length} ");
        }
        return Container(
          margin: EdgeInsets.symmetric(horizontal: 10),
          color: Colors.white,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 8),
                    child: Text(mMMYEEEEFormat.format(DateTime.now())),
                  ),
                  TextButton(
                    onPressed: () {
                      ref.read(incomeListProviderService.notifier).getAllIncome();
                      Get.to(IncomeListPage());
                    },
                    child: Text("See All"),
                  ),
                ],
              ),

              (incomeData.isNotEmpty)
                  ? Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Wrap(
                        spacing: 2,
                        // direction: Axis.vertical,
                        children: incomeData
                            .map(
                              (e) => TransactionItemWidget(
                                transactionType: TransactionType.income,
                                id: e.id,
                                title: e.provider?.name,
                                amount: e.amount.toString(),
                                income: e,
                              ),
                            )
                            .toList(),
                      ),
                    )
                  : Padding(
                      padding: const EdgeInsets.symmetric(vertical: 20.0),
                      child: Center(
                        child: Text(
                          "Empty Income Transaction",
                          style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
            ],
          ),
        );
      },
    );
  }
}
