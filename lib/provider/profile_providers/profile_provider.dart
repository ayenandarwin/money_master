import 'dart:developer';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:money_manager_app/data/repository/profile_repo.dart';
import 'package:money_manager_app/data/storage/secure_storage.dart';
import 'package:money_manager_app/domain/models/profile_data_model.dart';

import '../../domain/state/api_state.dart';
import '../../utils/api.dart';

class ProfileProvider extends StateNotifier<ApiState> {
  ProfileProvider(ProfileRepository profileRepo)
    : profileRepository = profileRepo,
      super(InitialState());

  late final ProfileRepository profileRepository;

  Future<void> getProfileData() async {
    state = LoadingState();
    final response = await profileRepository.getProfileData("${APIURL.mainUrl}/me");
    if (response is SuccessState) {
      final ProfileData profileData = ProfileData.fromJson(response.data);
      state = SuccessState(profileData);
      MySecureStorage.shared.addValue("UserId", profileData.id.toString());
    } else if (response is ErrorState) {
      state = ErrorState(response.error, response.errorType);
    } else {
      state = OtherState("other");
    }
  }
}
