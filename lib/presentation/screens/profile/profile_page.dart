import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:money_manager_app/domain/models/profile_data_model.dart';
import 'package:money_manager_app/domain/state/api_state.dart';
import 'package:money_manager_app/provider/service_providers/service_provider.dart';

import '../../../data/storage/secure_storage.dart';
import '../../../utils/color.dart';
import '../login/login.dart';

class ProfilePage extends ConsumerWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Consumer(
            builder: (context, profileRef, child) {
              final profileState = profileRef.watch(profileProviderService);
              ProfileData? profileData;
              if (profileState is SuccessState) {
                profileData = profileState.data;
              }
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        height: 70,
                        width: 70,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(100),
                          color: Colors.grey,
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(100),
                          child: Image.asset('assets/images/rose.jpg', fit: BoxFit.cover),
                        ),
                      ),
                      const SizedBox(width: 20),
                      Expanded(
                        flex: 3,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              profileData?.name ?? "-",
                              style: const TextStyle(
                                color: Colors.black,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 5),
                            Text(
                              profileData?.email ?? "-",
                              style: TextStyle(fontSize: 14, color: Colors.black.withOpacity(0.6)),
                            ),
                            const SizedBox(height: 5),
                            Text(
                              profileData?.role ?? "-",
                              style: const TextStyle(
                                fontSize: 16,
                                color: Color.fromARGB(255, 75, 244, 162),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  ProfileSettingTile(
                    leadingIcon: Icon(Icons.person),
                    title: "Account Info".tr,
                    onTap: () {},
                  ),
                  ProfileSettingTile(
                    leadingIcon: Icon(Icons.language),
                    title: "Language".tr,
                    onTap: () {},
                  ),
                  ProfileSettingTile(
                    leadingIcon: Icon(Icons.help_outline),
                    title: "Help & feedback".tr,
                    onTap: () {},
                  ),
                  ProfileSettingTile(
                    leadingIcon: Icon(Icons.privacy_tip_outlined),
                    title: "Privacy & policy".tr,
                    onTap: () {},
                  ),
                  const SizedBox(height: 40),
                  InkWell(
                    onTap: () {
                      MySecureStorage.shared.addValue("token", null);
                      Get.to(() => const LoginPage());
                    },
                    child: Center(
                      child: Container(
                        height: 50,
                        width: 100,
                        decoration: BoxDecoration(
                          color: primary,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Center(
                          child: Text(
                            'Logout'.tr,
                            style: const TextStyle(
                              fontFamily: 'Century',
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class ProfileSettingTile extends StatelessWidget {
  const ProfileSettingTile({
    super.key,
    required this.title,
    required this.leadingIcon,
    required this.onTap,
  });

  final String? title;
  final Widget? leadingIcon;
  final Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: ListTile(
        onTap: onTap,
        tileColor: Colors.white,
        leading: leadingIcon,
        title: Text(title ?? "-"),
      ),
    );
  }
}
