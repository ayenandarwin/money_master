import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:money_manager_app/data/storage/secure_storage.dart';
import 'package:money_manager_app/utils/app_utils.dart';
import 'package:money_manager_app/utils/color.dart';

import '../../../domain/models/transaction_summary_data_model.dart';
import '../../../provider/service_providers/service_provider.dart';
import '../../../utils/app_constants.dart';
import '../../widgets/add_transaction_widgets/expense_categories_item_widget.dart';
import '../../widgets/add_transaction_widgets/income_providers_item_widget.dart';
import '../../widgets/add_transaction_widgets/keypad_widget.dart';
import '../../widgets/add_transaction_widgets/transfer_item_widget.dart';
import '../../widgets/comon_widget/value_listener.dart';

class AddTransactionScreen extends ConsumerStatefulWidget {
  const AddTransactionScreen({
    super.key,
    required this.transactionType,
    this.incomes,
    this.expenses,
    this.isUpdate = false,
  });

  final Incomes? incomes;
  final Expenses? expenses;
  final TransactionType transactionType;
  final bool isUpdate;

  @override
  ConsumerState<AddTransactionScreen> createState() => _AddTransactionScreenState();
}

class _AddTransactionScreenState extends ConsumerState<AddTransactionScreen> {
  ValueNotifier<TransactionType> selectedTransactionType = ValueNotifier(TransactionType.expense);
  ValueNotifier<String?> selectedItemId = ValueNotifier(null);

  @override
  void initState() {
    super.initState();
    selectedTransactionType.value = widget.transactionType;
    selectedItemId.value = (widget.incomes != null)
        ? widget.incomes?.provider?.id.toString()
        : (widget.incomes != null)
        ? widget.expenses?.category?.id.toString()
        : null;
    selectedItemId.value = (widget.transactionType == TransactionType.income)
        ? widget.incomes?.provider?.id.toString()
        : widget.expenses?.category?.id.toString();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      //Categories Data
      ref.read(categoriesProviderService.notifier).getCategoriesData();
      //Provider Data
      ref.read(providerItemsProviderService.notifier).getProvidersData();
    });
    print("Selected Id  : ${selectedItemId.value}");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        foregroundColor: Colors.black,
        leading: IconButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          icon: Icon(Icons.arrow_back, color: Colors.black),
        ),
        title: const Text('Add'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.currency_exchange), // Currency symbol icon
            onPressed: () {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(const SnackBar(content: Text('Change currency feature')));
            },
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            // Expense/Income/Transfer Tabs
            ValueListener(
              valueListenable: selectedTransactionType,
              child: (val) {
                return Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                      child: Container(
                        decoration: BoxDecoration(
                          color: Theme.of(context).cardTheme.color,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: TransactionType.values.map((type) {
                            return Expanded(
                              child: GestureDetector(
                                onTap: () {
                                  selectedTransactionType.value = type;
                                  selectedItemId.value = null;
                                },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(vertical: 12),
                                  decoration: BoxDecoration(
                                    color: (selectedTransactionType.value == type)
                                        ? primary
                                        : Colors.transparent,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  alignment: Alignment.center,
                                  child: Text(
                                    type.name.toUpperCase(),
                                    style: TextStyle(
                                      color: (selectedTransactionType.value == type)
                                          ? Colors.white
                                          : Colors.black54,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    if (selectedTransactionType.value == TransactionType.expense)
                      Column(
                        children: [
                          ExpenseCategoriesItemWidget(
                            selectedId: int.tryParse("${selectedItemId.value}"),
                            onPickedId: (val) {
                              selectedItemId.value = val;
                              log("Expanded Items Id : $val");
                            },
                          ),
                        ],
                      ),
                    if (selectedTransactionType.value == TransactionType.income)
                      IncomeProvidersItemWidget(
                        selectedId: int.tryParse("${selectedItemId.value}"),
                        onPickedId: (val) {
                          selectedItemId.value = val;
                          log("Income Items Id : $val");
                        },
                      ),
                    if (selectedTransactionType.value == TransactionType.transfer)
                      TransferItemWidget(),
                    ValueListener(
                      valueListenable: selectedItemId,
                      child: (id) {
                        return SizedBox(
                          height: 400,
                          child: CalculatorScreen(
                            keypadSubmit: (val) async {
                              if (selectedItemId.value == null) {
                                final userId = await MySecureStorage.shared.readValue("UserId");
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text('Please Choose Item $userId')),
                                );
                              } else {
                                Map<String, dynamic> requestBody = {};
                                requestBody["amount"] = val["amount"];
                                requestBody["description"] = "Salary from KBZ Bank";
                                if (selectedTransactionType.value == TransactionType.expense) {
                                  requestBody["category_id"] = selectedItemId.value;
                                }
                                if (selectedTransactionType.value == TransactionType.income) {
                                  requestBody["user_id"] = "16";
                                  requestBody["provider_id"] = selectedItemId.value;
                                }
                                print("............ ${widget.isUpdate}");

                                if (widget.isUpdate == false) {
                                  (selectedTransactionType.value == TransactionType.expense)
                                      ? ref
                                            .read(incomeExpanseProviderService.notifier)
                                            .crateExpanse(requestBody)
                                      : ref
                                            .read(incomeExpanseProviderService.notifier)
                                            .crateIncome(requestBody);
                                  ref
                                      .read(transactionProviderService.notifier)
                                      .fetchTransactionDataByDate(ymdFormat.format(DateTime.now()));
                                  Navigator.pop(context);
                                } else {
                                  AppUtils.showSnackBar(
                                    "Update Function not Availavble",
                                    StatusColor.error,
                                    context,
                                  );
                                }
                              }
                            },
                          ),
                        );
                      },
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

/*Widget _buildCalculatorKeypad(BuildContext context) {
    final List<String> buttons = [
      '7', '8', '9', 'Today', '+',
      '4', '5', '6', '-', '⌫',
      '1', '2', '3', '.', '✓',
      '0', // '0' is alone in the last row
    ];

    return Container(
      padding: const EdgeInsets.all(8.0),
      color: Theme.of(context).scaffoldBackgroundColor, // Match background
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 5, // 5 columns as per image
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
          childAspectRatio: 1.5, // Adjust for rectangular buttons
        ),
        itemCount: buttons.length,
        itemBuilder: (context, index) {
          final buttonText = buttons[index];
          Color buttonColor = Theme.of(context).cardTheme.color!; // Default dark color
          Color textColor = Colors.black;
          double fontSize = 24;

          if (buttonText == '✓') {
            buttonColor = primary;
            textColor = Colors.white;
          } else if (buttonText == 'Today' ||
              buttonText == '+' ||
              buttonText == '-' ||
              buttonText == '⌫') {
            buttonColor = Theme.of(context).cardTheme.color!;
            fontSize = 20;
          } else if (buttonText == '.') {
            fontSize = 30; // Larger for dot
          }

          return GestureDetector(
            onTap: () => _onCalculatorButtonPressed(buttonText),
            child: Container(
              decoration: BoxDecoration(
                color: buttonColor,
                borderRadius: BorderRadius.circular(12),
              ),
              alignment: Alignment.center,
              child: Text(
                buttonText,
                style: TextStyle(color: textColor, fontSize: fontSize, fontWeight: FontWeight.bold),
              ),
            ),
          );
        },
      ),
    );
  }*/
