import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:money_manager_app/domain/models/transaction_summary_data_model.dart';
import 'package:money_manager_app/presentation/widgets/record_page_widgets/summary_income_expand_widget.dart';

import '../../../domain/state/api_state.dart';
import '../../../provider/service_providers/service_provider.dart';
import '../../../utils/app_constants.dart';
import '../comon_widget/date_picker_widget.dart';
import '../comon_widget/value_listener.dart';

class SummaryWidget extends ConsumerWidget {
  const SummaryWidget({super.key, this.data});

  final TransactionSummaryData? data;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ValueNotifier<String> pickedDate = ValueNotifier(mmdFormat.format(DateTime.now()));

    return Container(
      margin: EdgeInsets.all(8),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ValueListener(
                valueListenable: pickedDate,
                child: (val) {
                  return Text(
                    pickedDate.value,
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  );
                },
              ),
              DatePickerWidget(
                datePickIcon: Icon(Icons.keyboard_arrow_down, color: Colors.black),
                onPicked: (val) {
                  pickedDate.value = mmdFormat.format(val ?? DateTime.now());
                  var postDate = ymdFormat.format(val ?? DateTime.now());
                  ref
                      .read(transactionProviderService.notifier)
                      .fetchTransactionDataByDate(postDate);
                },
              ),
            ],
          ),
          Consumer(
            builder: (context, transactionRef, child) {
              final transactionState = transactionRef.watch(transactionProviderService);
              TransactionSummaryData? summaryData;
              if (transactionState is SuccessState) {
                summaryData = transactionState.data;
                log("Trans UI Success ${transactionState.data} ");
              }
              return Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.teal.shade700,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Total Balance",
                          style: Theme.of(
                            context,
                          ).textTheme.bodyLarge!.copyWith(color: Colors.white),
                        ),
                        const Spacer(),
                        Icon(Icons.more_horiz, color: Colors.white.withOpacity(0.8)),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 15.0),
                      child: (summaryData?.summary?.balance == null)
                          ? Center(child: CircularProgressIndicator())
                          : Text(
                              NumberFormat.currency(
                                symbol: '',
                                decimalDigits: 0,
                              ).format(summaryData?.summary?.balance ?? 0),
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        SummaryIncomeExpandWidget(
                          icon: Icon(Icons.arrow_downward, color: Colors.redAccent),
                          title: "Expenses",
                          amount: summaryData?.summary?.totalExpense.toString() ?? "0",
                        ),
                        SummaryIncomeExpandWidget(
                          icon: Icon(Icons.arrow_upward, color: Colors.greenAccent),
                          title: "Income",
                          amount: summaryData?.summary?.totalIncome.toString() ?? "0",
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
