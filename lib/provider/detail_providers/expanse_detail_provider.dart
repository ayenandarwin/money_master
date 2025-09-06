import 'dart:developer';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repository/income_expanse_repo/income_expanse_repo.dart';
import '../../domain/state/api_state.dart';
import '../../utils/api.dart';

class ExpanseDetailProvider extends StateNotifier<ApiState> {
  ExpanseDetailProvider(IncomeExpandRepository incomeExpanseRepo)
    : incomeExpandRepository = incomeExpanseRepo,
      super(InitialState());

  late final IncomeExpandRepository incomeExpandRepository;

  Future<void> getExpanseDetail(String id) async {
    state = LoadingState();
    final response = await incomeExpandRepository.detailExpanse("${APIURL.mainUrl}/incomes/$id");
    if (response is SuccessState) {
      state = SuccessState(response.data);
      log("ExpanseDetail Provide Success : ${response.data}");
    } else if (response is ErrorState) {
      state = ErrorState(response.error, response.errorType);
    } else {
      state = OtherState("other");
    }
  }
}
