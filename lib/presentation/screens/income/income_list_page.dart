import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:money_manager_app/domain/models/income_data_model.dart';
import 'package:money_manager_app/presentation/screens/transaction_edit_page.dart';
import 'package:money_manager_app/provider/service_providers/service_provider.dart';
import 'package:pull_to_refresh_flutter3/pull_to_refresh_flutter3.dart';

import '../../../domain/state/infinite_state.dart';
import '../../../utils/app_constants.dart';
import '../../../utils/app_utils.dart';
import '../../widgets/infinite_widgets/infinite_list_widget.dart';

class IncomeListPage extends ConsumerStatefulWidget {
  const IncomeListPage({super.key});

  @override
  ConsumerState<IncomeListPage> createState() => _IncomeListPageState();
}

class _IncomeListPageState extends ConsumerState<IncomeListPage> {
  final _refCtl = RefreshController();

  @override
  Widget build(BuildContext context) {
    //super.build(context);
    ref.listen(incomeListProviderService, (previous, state) {
      if (state is InfiniteSuccess<IncomeData>) {
        if (state.page is PageNoMore) {
          _refCtl.loadNoData();
        } else {
          _refCtl
            ..refreshCompleted()
            ..loadComplete();
        }
      }
    });
    return Scaffold(
      appBar: AppBar(title: Text("Income List")),
      body: Consumer(
        builder: (context, consumerRef, child) {
          final incomeData = consumerRef.watch(incomeListProviderService);
          if (incomeData is InfiniteLoading<IncomeData>) {
            return const Center(child: CircularProgressIndicator());
          }
          return InfiniteListWidget<IncomeData>(
            refreshController: _refCtl,
            onRefresh: () => consumerRef.read(incomeListProviderService.notifier).getAllIncome(),
            onLoading: () => consumerRef.read(incomeListProviderService.notifier).loadMoreIncome(),
            enablePullUp: true,
            items: incomeData.data ?? [],
            itemWidget: (data, index) {
              return IncomeListItem(data: data);
            },
          );
        },
      ),
    );
  }
}

class IncomeListItem extends ConsumerWidget {
  const IncomeListItem({super.key, required this.data});

  final IncomeData data;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 8, horizontal: 10),
      padding: EdgeInsets.symmetric(vertical: 8, horizontal: 10),
      color: Colors.white,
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
                    children: [Text(data.provider?.name ?? "-"), Text(data.amount.toString())],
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
                                      ref
                                          .read(incomeExpanseProviderService.notifier)
                                          .deleteIncome(data.id.toString());
                                      ref.read(incomeListProviderService.notifier).getAllIncome();
                                      ref
                                          .read(transactionProviderService.notifier)
                                          .fetchTransactionDataByDate(
                                            ymdFormat.format(DateTime.now()),
                                          );
                                      Navigator.pop(context);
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
                    onPressed: () => Get.to(TransactionEditPage()),
                    icon: Icon(Icons.edit),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
