import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../domain/models/categories_data_model.dart';
import '../../../domain/state/api_state.dart';
import '../../../provider/service_providers/service_provider.dart';
import '../../../utils/color.dart';
import '../comon_widget/value_listener.dart';
import 'add_transaction_items_grid.dart';

class ExpenseCategoriesItemWidget extends StatefulWidget {
  const ExpenseCategoriesItemWidget({super.key, this.onPickedId, this.selectedId});

  final Function(String?)? onPickedId;
  final int? selectedId;

  @override
  State<ExpenseCategoriesItemWidget> createState() => _ExpenseCategoriesItemWidgetState();
}

class _ExpenseCategoriesItemWidgetState extends State<ExpenseCategoriesItemWidget> {
  ValueNotifier<int?> isSelected = ValueNotifier(null);

  @override
  void initState() {
    print("Hello El.........................@@@@@@@@@@@@@@ ${widget.selectedId}");
    if (widget.selectedId != null) {
      isSelected.value = widget.selectedId;
    } else {
      print("Hello El.........................@@@@@@@@@@@@@@");
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.35,
      child: Consumer(
        builder: (context, categoryRef, child) {
          final expandItemCategoriesState = categoryRef.watch(categoriesProviderService);
          if (expandItemCategoriesState is SuccessState) {
            List<CategoriesData> categoriesData = List.from(
              expandItemCategoriesState.data,
            ).map((dynamic e) => CategoriesData.fromJson(e)).toList();
            return AddTransactionItemsGrid<CategoriesData>(
              items: categoriesData,
              itemWidget: (data, index) {
                return GestureDetector(
                  onTap: () {
                    isSelected.value = data.id;
                    widget.onPickedId?.call(data.id.toString());
                  },
                  child: ValueListener(
                    valueListenable: isSelected,
                    child: (val) {
                      return Column(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: (isSelected.value == data.id)
                                  ? primary
                                  : Theme.of(context).cardTheme.color,
                              //color: primary,
                              shape: BoxShape.circle,
                              //border: Border.all(color: primary, width: 2),
                            ),
                            child: Icon(
                              Icons.monetization_on,
                              color: (isSelected.value == data.id) ? Colors.white : primary,
                              size: 30,
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            categoriesData[index].name.toString(),
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: (isSelected.value == data.id) ? primary : Colors.black54,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                );
              },
            );
          } else {
            return Center(child: CircularProgressIndicator());
          }
        },
      ),
    );
  }
}
