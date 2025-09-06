import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';

import '../../../domain/models/transaction_summary_data_model.dart';
import '../../../domain/state/api_state.dart';
import '../../../provider/service_providers/service_provider.dart';
import '../../../utils/app_constants.dart';
import '../../screens/expanse/expanse_list_page.dart';
import '../comon_widget/transaction_item_widget.dart';

class ExpanseItemWidget extends ConsumerWidget {
  const ExpanseItemWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Consumer(
      builder: (context, expanseRef, child) {
        final transactionState = expanseRef.watch(transactionProviderService);
        List<Expenses> expensesData = [];
        if (transactionState is SuccessState) {
          expensesData = transactionState.data.expenses ?? [];
          log("Trans UI Success ${expensesData.length} ");
        }
        return Container(
          width: MediaQuery.sizeOf(context).width,
          margin: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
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
                      ref.read(expanseListProviderService.notifier).getAllExpanse();
                      Get.to(ExpanseListPage());
                    },
                    child: Text("See All"),
                  ),
                ],
              ),
              (expensesData.isNotEmpty)
                  ? Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Wrap(
                        spacing: 2,
                        // direction: Axis.vertical,
                        children: expensesData
                            .map(
                              (e) => TransactionItemWidget(
                                transactionType: TransactionType.expense,
                                id: e.id,
                                title: e.category?.name,
                                amount: e.amount.toString(),
                                expenses: e,
                              ),
                            )
                            .toList(),
                      ),
                    )
                  : Padding(
                      padding: const EdgeInsets.symmetric(vertical: 20.0),
                      child: Center(
                        child: Text(
                          "Empty Expanse Transaction",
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
