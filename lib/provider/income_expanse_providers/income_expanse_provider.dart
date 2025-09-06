import 'dart:developer';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repository/income_expanse_repo/income_expanse_repo.dart';
import '../../domain/state/api_state.dart';
import '../../utils/api.dart';

class IncomeExpanseProvider extends StateNotifier<ApiState> {
  IncomeExpanseProvider(IncomeExpandRepository incomeExpanseRepo)
    : incomeExpanseRepository = incomeExpanseRepo,
      super(InitialState());

  late final IncomeExpandRepository incomeExpanseRepository;

  Future<void> crateIncome(Object? incomeBody) async {
    state = LoadingState();
    final response = await incomeExpanseRepository.createIncome(
      "${APIURL.mainUrl}/incomes",
      incomeBody,
    );
    if (response is SuccessState) {
      state = SuccessState("Income Created");
      log("Transaction Provide Create Income Success : ${response.data}");
    } else if (response is ErrorState) {
      state = ErrorState(response.error, response.errorType);
    } else {
      state = OtherState("other");
    }
  }

  Future<void> crateExpanse(Object? incomeBody) async {
    state = LoadingState();
    final response = await incomeExpanseRepository.createExpanse(
      "${APIURL.mainUrl}/expenses",
      incomeBody,
    );
    if (response is SuccessState) {
      state = SuccessState("Expanse Created");
      log("Transaction Provide Create Expanse Success : ${response.data}");
    } else if (response is ErrorState) {
      state = ErrorState(response.error, response.errorType);
    } else {
      state = OtherState("other");
    }
  }

  Future<void> deleteExpanse(String? id) async {
    state = LoadingState();
    final response = await incomeExpanseRepository.deleteExpanse("${APIURL.mainUrl}/expenses/$id");
    log("deleteExpanse Provider  : ${response}");
    if (response is SuccessState) {
      state = SuccessState("Delete Expanse Success");
      log("deleteExpanse Provider  Success : ${response.data}");
    } else if (response is ErrorState) {
      state = ErrorState(response.error, response.errorType);
    } else {
      state = OtherState("other");
    }
  }

  Future<void> deleteIncome(String? id) async {
    state = LoadingState();
    final response = await incomeExpanseRepository.deleteIncome("${APIURL.mainUrl}/incomes/$id");
    log("deleteIncome Provider  : ${response}");
    if (response is SuccessState) {
      state = SuccessState("Delete Income Success");
      log("deleteIncome Provider  Success : ${response.data}");
    } else if (response is ErrorState) {
      state = ErrorState(response.error, response.errorType);
    } else {
      state = OtherState("other");
    }
  }
}
