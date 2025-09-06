import 'dart:developer';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:money_manager_app/data/repository/transaction_repo.dart';
import 'package:money_manager_app/domain/models/transaction_summary_data_model.dart';

import '../../domain/state/api_state.dart';
import '../../utils/api.dart';

class TransactionDataProvider extends StateNotifier<ApiState> {
  TransactionDataProvider(TransactionRepository transactionRepo)
    : transactionRepository = transactionRepo,
      super(InitialState());

  late final TransactionRepository transactionRepository;

  Future<void> fetchTransactionDataByDate(String filterDate) async {
    state = LoadingState();
    Map<String, dynamic> requestBody = {};
    requestBody["date"] = filterDate;
    final response = await transactionRepository.fetchTransactionData(
      "${APIURL.mainUrl}/transaction-data-by-date",
      requestBody,
    );
    if (response is SuccessState) {
      final TransactionSummaryData transactionData = TransactionSummaryData.fromJson(
        response.data["data"],
      );
      state = SuccessState(transactionData);
      log("Transaction Provide Success : ${response.data}");
    } else if (response is ErrorState) {
      state = ErrorState(response.error, response.errorType);
    } else {
      state = OtherState("other");
    }
  }
}
