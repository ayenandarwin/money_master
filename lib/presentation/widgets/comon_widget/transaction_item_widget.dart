import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:money_manager_app/presentation/screens/expanse/expanse_detail_page.dart';
import 'package:money_manager_app/presentation/screens/income/income_detail_page.dart';
import 'package:money_manager_app/provider/service_providers/service_provider.dart';
import 'package:money_manager_app/utils/app_constants.dart';
import 'package:money_manager_app/utils/app_utils.dart';

import '../../../domain/models/transaction_summary_data_model.dart';
import '../../screens/add_transation/add_transaction.dart';

class TransactionItemWidget extends ConsumerWidget {
  const TransactionItemWidget({
    super.key,
    required this.transactionType,
    this.id,
    this.title,
    this.amount,
    this.income,
    this.expenses,
  });

  final TransactionType transactionType;
  final int? id;
  final String? title;
  final String? amount;
  final Incomes? income;
  final Expenses? expenses;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    String? amount = (income?.amount != null)
        ? income?.amount.toString()
        : (expenses?.amount != null)
        ? expenses?.amount.toString()
        : "-";

    return InkWell(
      onTap: () {
        if (transactionType == TransactionType.income) {
          ref.read(incomeDetailProviderService.notifier).getIncomeDetail(id.toString());
          Get.to(IncomeDetailPage(id: id.toString()));
        } else {
          ref.read(expandDetailProviderService.notifier).getExpanseDetail(id.toString());
          Get.to(ExpanseDetailPage(id: id.toString()));
        }
      },
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 8),
        padding: EdgeInsets.symmetric(vertical: 8),
        color: Colors.grey.shade100,
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    CircleAvatar(),
                    SizedBox(width: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        (transactionType == TransactionType.income)
                            ? Text(income?.description ?? "-")
                            : Text(expenses?.description ?? "-"),
                        (transactionType == TransactionType.income)
                            ? Text(income?.amount.toString() ?? "-")
                            : Text(expenses?.amount.toString() ?? "-"),
                      ],
                    ),
                  ],
                ),
                Row(
                  children: [
                    IconButton(
                      onPressed: () {
                        AppUtils.emptyDialog(
                          context,
                          SizedBox(
                            height: 150,
                            width: 300,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                Text("Are you sure delete"),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                  children: [
                                    ElevatedButton(
                                      onPressed: () {
                                        log("TRANSACTION TYPE : ${transactionType.name}");
                                        if (transactionType == TransactionType.expense) {
                                          ref
                                              .read(incomeExpanseProviderService.notifier)
                                              .deleteExpanse(id.toString());
                                          Navigator.pop(context);
                                        } else {
                                          ref
                                              .read(incomeExpanseProviderService.notifier)
                                              .deleteIncome(id.toString());
                                          Navigator.pop(context);
                                        }
                                        ref
                                            .read(transactionProviderService.notifier)
                                            .fetchTransactionDataByDate(
                                              ymdFormat.format(DateTime.now()),
                                            );
                                      },
                                      child: Text("Yes"),
                                    ),
                                    ElevatedButton(
                                      onPressed: () {
                                        Navigator.pop(context);
                                      },
                                      child: Text("Cancel"),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                      icon: Icon(Icons.delete),
                    ),
                    IconButton(
                      onPressed: () {
                        (transactionType == TransactionType.income)
                            ? Get.to(
                                AddTransactionScreen(
                                  incomes: income,
                                  transactionType: TransactionType.income,
                                  isUpdate: true,
                                ),
                              )
                            : Get.to(
                                AddTransactionScreen(
                                  expenses: expenses,
                                  transactionType: TransactionType.expense,
                                  isUpdate: true,
                                ),
                              );

                        ;
                      },
                      icon: Icon(Icons.edit),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
