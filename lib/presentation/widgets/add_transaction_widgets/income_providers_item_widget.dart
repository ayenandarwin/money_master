import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../domain/models/provider_items_data_model.dart';
import '../../../domain/state/api_state.dart';
import '../../../provider/service_providers/service_provider.dart';
import '../../../utils/color.dart';
import '../comon_widget/value_listener.dart';
import 'add_transaction_items_grid.dart';

class IncomeProvidersItemWidget extends StatefulWidget {
  const IncomeProvidersItemWidget({super.key, this.onPickedId, this.selectedId});

  final Function(String?)? onPickedId;
  final int? selectedId;

  @override
  State<IncomeProvidersItemWidget> createState() => _IncomeProvidersItemWidgetState();
}

class _IncomeProvidersItemWidgetState extends State<IncomeProvidersItemWidget> {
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
        builder: (context, providerRef, child) {
          final incomeProviderItemsState = providerRef.watch(providerItemsProviderService);
          if (incomeProviderItemsState is SuccessState) {
            List<ProviderItemsData> providersData = List.from(
              incomeProviderItemsState.data,
            ).map((dynamic e) => ProviderItemsData.fromJson(e)).toList();
            return AddTransactionItemsGrid<ProviderItemsData>(
              items: providersData,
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
                              border: Border.all(color: Colors.white, width: 2),
                            ),
                            child: Icon(
                              Icons.monetization_on,
                              color: (isSelected.value == data.id) ? Colors.white : primary,
                              size: 30,
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            providersData[index].name.toString(),
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: (isSelected.value == index) ? primary : Colors.black54,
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
          // return AddTransactionItemsGrid();
        },
      ),
    );
  }
}
