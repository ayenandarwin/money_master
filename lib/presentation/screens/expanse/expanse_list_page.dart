import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:money_manager_app/domain/models/expanse_data_model.dart';
import 'package:money_manager_app/presentation/screens/transaction_edit_page.dart';
import 'package:money_manager_app/provider/service_providers/service_provider.dart';
import 'package:pull_to_refresh_flutter3/pull_to_refresh_flutter3.dart';

import '../../../domain/state/infinite_state.dart';
import '../../../utils/app_constants.dart';
import '../../../utils/app_utils.dart';
import '../../widgets/infinite_widgets/infinite_list_widget.dart';

class ExpanseListPage extends ConsumerStatefulWidget {
  const ExpanseListPage({super.key});

  @override
  ConsumerState<ExpanseListPage> createState() => _IncomeListPageState();
}

class _IncomeListPageState extends ConsumerState<ExpanseListPage> {
  final _refCtl = RefreshController();

  @override
  Widget build(BuildContext context) {
    //super.build(context);
    ref.listen(expanseListProviderService, (previous, state) {
      if (state is InfiniteSuccess<ExpanseData>) {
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
      appBar: AppBar(title: Text("Expanse List")),
      body: Consumer(
        builder: (context, consumerRef, child) {
          final expanseData = consumerRef.watch(expanseListProviderService);
          if (expanseData is InfiniteLoading<ExpanseData>) {
            return const Center(child: CircularProgressIndicator());
          }
          return InfiniteListWidget<ExpanseData>(
            refreshController: _refCtl,
            onRefresh: () => consumerRef.read(expanseListProviderService.notifier).getAllExpanse(),
            onLoading: () =>
                consumerRef.read(expanseListProviderService.notifier).loadMoreExpanse(),
            enablePullUp: true,
            items: expanseData.data ?? [],
            itemWidget: (data, index) {
              return ExpanseListItem(data: data);
            },
          );
        },
      ),
    );
  }
}

class ExpanseListItem extends ConsumerWidget {
  const ExpanseListItem({super.key, required this.data});

  final ExpanseData data;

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
                    children: [Text(data.category?.name ?? "-"), Text(data.amount.toString())],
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
                                          .deleteExpanse(data.id.toString());
                                      ref.read(expanseListProviderService.notifier).getAllExpanse();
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
