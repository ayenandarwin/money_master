import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:money_manager_app/domain/models/expanse_detail_model.dart';
import 'package:money_manager_app/provider/service_providers/service_provider.dart';

import '../../../domain/state/api_state.dart';
import '../income/income_detail_page.dart';

class ExpanseDetailPage extends StatelessWidget {
  const ExpanseDetailPage({super.key, this.id});

  final String? id;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Expand Detail")),
      body: Consumer(
        builder: (context, expanseRef, child) {
          final expanseDataState = expanseRef.watch(expandDetailProviderService);
          if (expanseDataState is LoadingState) {
            return Center(child: CircularProgressIndicator());
          } else if (expanseDataState is SuccessState) {
            ExpanseDetailData data = ExpanseDetailData.fromJson(expanseDataState.data);
            return Padding(
              padding: const EdgeInsets.all(15.0),
              child: Column(
                children: [
                  Row(children: [CircleAvatar(), SizedBox(width: 20), Text("Title")]),
                  DetailDescriptionWidget(label: "Type", value: "Expanse"),
                  DetailDescriptionWidget(label: "Amount", value: "${data.amount}"),
                  DetailDescriptionWidget(label: "Date", value: "${data.createdAt}", showDate: true),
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
