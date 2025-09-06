import 'dart:developer';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:money_manager_app/data/repository/categories_repo.dart';

import '../../domain/state/api_state.dart';
import '../../utils/api.dart';

class CategoriesProvider extends StateNotifier<ApiState> {
  CategoriesProvider(CategoriesRepository categoriesRepo) : categoriesRepository = categoriesRepo, super(InitialState());

  late final CategoriesRepository categoriesRepository;

  Future<void> getCategoriesData() async {
    state = LoadingState();
    Map<String, dynamic> requestBody = {};
    final response = await categoriesRepository.getCategories("${APIURL.mainUrl}/categories");
    if (response is SuccessState) {
      state = SuccessState(response.data);
      log("Categories Provide Success : ${response.data}");
    } else if (response is ErrorState) {
      state = ErrorState(response.error, response.errorType);
    } else {
      state = OtherState("other");
    }
  }
}