import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:money_manager_app/domain/models/income_detail_model.dart';
import 'package:money_manager_app/domain/state/api_state.dart';
import 'package:money_manager_app/provider/service_providers/service_provider.dart';

class IncomeDetailPage extends StatelessWidget {
  const IncomeDetailPage({super.key, this.id});

  final String? id;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Income Detail")),
      body: Consumer(
        builder: (context, incomeRef, child) {
          final incomeDataState = incomeRef.watch(incomeDetailProviderService);
          if (incomeDataState is LoadingState) {
            return Center(child: CircularProgressIndicator());
          } else if (incomeDataState is SuccessState) {
            IncomeDetailData data = IncomeDetailData.fromJson(incomeDataState.data);
            return Padding(
              padding: const EdgeInsets.all(15.0),
              child: Column(
                children: [
                  Row(children: [CircleAvatar(), SizedBox(width: 20), Text("Title")]),
                  DetailDescriptionWidget(label: "Type", value: "Income"),
                  DetailDescriptionWidget(label: "Amount", value: "${data.amount}"),
                  DetailDescriptionWidget(
                    label: "Date",
                    value: "${data.createdAt}",
                    showDate: true,
                  ),
                  DetailDescriptionWidget(label: "Note", value: "${data.description}"),
                ],
              ),
            );
          } else {
            return Center(child: Text("Something Wrong"));
          }
        },
      ),
    );
  }
}

class DetailDescriptionWidget extends StatelessWidget {
  const DetailDescriptionWidget({super.key, this.label, this.value, this.showDate = false});

  final String? label;
  final String? value;
  final bool showDate;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(width: MediaQuery.sizeOf(context).width * 0.3, child: Text(label ?? "-")),
          SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [Text(value ?? "-"), showDate ? Text("Add Jul 16") : SizedBox.shrink()],
            ),
          ),
        ],
      ),
    );
  }
}
