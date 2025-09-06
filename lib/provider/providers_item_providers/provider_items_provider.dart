import 'dart:developer';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repository/provider_repo.dart';
import '../../domain/state/api_state.dart';
import '../../utils/api.dart';

class ProviderItemsProvider extends StateNotifier<ApiState> {
  ProviderItemsProvider(ProviderRepository providerRepo)
    : providerRepository = providerRepo,
      super(InitialState());

  late final ProviderRepository providerRepository;

  Future<void> getProvidersData() async {
    state = LoadingState();
    Map<String, dynamic> requestBody = {};
    final response = await providerRepository.getProviders("${APIURL.mainUrl}/providers");
    if (response is SuccessState) {
      state = SuccessState(response.data);
      log("Providers Item Provide Success : ${response.data}");
    } else if (response is ErrorState) {
      state = ErrorState(response.error, response.errorType);
    } else {
      state = OtherState("other");
    }
  }
}
