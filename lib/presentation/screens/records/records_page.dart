import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../domain/models/transaction_summary_data_model.dart';
import '../../../domain/state/api_state.dart';
import '../../../provider/service_providers/service_provider.dart';
import '../../../utils/app_constants.dart';
import '../../../utils/app_utils.dart';
import '../../widgets/record_page_widgets/Income_item_widget.dart';
import '../../widgets/record_page_widgets/expanse_item_widget.dart';
import '../../widgets/record_page_widgets/summary_widget.dart';

class RecordsPage extends ConsumerStatefulWidget {
  const RecordsPage({super.key});

  @override
  ConsumerState<RecordsPage> createState() => _RecordsPageState();
}

class _RecordsPageState extends ConsumerState<RecordsPage> {
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      ref
          .read(transactionProviderService.notifier)
          .fetchTransactionDataByDate(ymdFormat.format(DateTime.now()));
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(incomeExpanseProviderService, (_, state) {
      if (state is LoadingState) {
        AppUtils.emptyDialog(context, const CircularProgressIndicator());
      }
      if (state is SuccessState) {
        Navigator.pop(context);
        AppUtils.showSnackBar(state.data, StatusColor.success, context);
      }
      if (state is ErrorState) {
        Navigator.pop(context);
        AppUtils.showSnackBar(state.error["message"], StatusColor.error, context);
      }
      if (state is OtherState) {
        Navigator.pop(context);
        AppUtils.showSnackBar("Other State Error", StatusColor.error, context);
      }
    });
    return Scaffold(
      appBar: AppBar(
        title: const Text('Money Tracker'),
        leading: IconButton(icon: const Icon(Icons.menu), onPressed: () {}),
        centerTitle: true,
        actions: [IconButton(icon: const Icon(Icons.search), onPressed: () {})],
      ),
      body: SafeArea(
        child: Consumer(
          builder: (context, transactionRef, child) {
            final transactionState = transactionRef.watch(transactionProviderService);
            TransactionSummaryData? summaryData;
            if (transactionState is SuccessState) {
              summaryData = transactionState.data;
              log("Trans UI Success ${transactionState.data} ");
            }
            return SingleChildScrollView(
              child: Column(
                children: [
                  SummaryWidget(data: summaryData),
                  IncomeItemWidget(),
                  ExpanseItemWidget(),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
