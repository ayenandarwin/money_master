import 'dart:developer';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:money_manager_app/utils/api.dart';

import '../../data/repository/auth_repo.dart';
import '../../domain/state/api_state.dart';

class AuthProvider extends StateNotifier<ApiState> {
  AuthProvider(AuthRepository authRepo) : authRepository = authRepo, super(InitialState());

  late final AuthRepository authRepository;

  Future<void> login(String email, String password) async {
    state = LoadingState();
    Map<String, dynamic> loginBody = {};
    loginBody["email"] = email;
    loginBody["password"] = password;
    final response = await authRepository.login("${APIURL.mainUrl}/auth/signin", loginBody);
    if (response is SuccessState) {
      state = SuccessState(response.data);
      log("Auth Provide Success : ${response.data}");
    } else if (response is ErrorState) {
      state = ErrorState(response.error, response.errorType);
    } else {
      state = OtherState("other");
    }
  }
}
