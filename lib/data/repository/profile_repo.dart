
import 'dart:developer';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/state/api_state.dart';
import '../../service/http_service/http_provider.dart';
import '../../service/http_service/http_service.dart';

abstract class ProfileRepository {
  Future<ApiState> getProfileData(String endPoint);
}

class ProfileRepositoryImpl implements ProfileRepository {
  late final HttpService _httpService;

  ProfileRepositoryImpl(this._httpService);

  @override
  Future<ApiState> getProfileData(String endPoint) async {
    final response = await _httpService.get(endPoint);
    log("ProfileData Response...... $response");
    if (response is ErrorState) {
      return ErrorState(response.error, response.errorType);
    }
    return response;
  }
}

final profileRepositoryProvider = Provider<ProfileRepositoryImpl>((ref) {
  final httpService = ref.watch(httpProvider);
  return ProfileRepositoryImpl(httpService);
});