import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:money_manager_app/presentation/screens/login/login.dart';
import 'package:money_manager_app/utils/color.dart';

import '../../data/storage/secure_storage.dart';
import 'navi_screen/navi_screen.dart';

class PreScreen extends StatefulWidget {
  const PreScreen({super.key});

  @override
  State<PreScreen> createState() => _PreScreenState();
}

class _PreScreenState extends State<PreScreen> {
  @override
  void initState() {
    //Future.delayed(const Duration(milliseconds: 2000), () => Get.off(() => const LoginPage()));
    super.initState();
    Future.delayed(const Duration(milliseconds: 1500), () async {
      final token = await MySecureStorage.shared.readValue("token");
      if (mounted) {
        (token != null) ? Get.off(() => MainScreen()) : Get.off(() => LoginPage());
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: primary,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(child: Image.asset('assets/images/wallet.png', width: 60, height: 60, scale: 0.1)),
        ],
      ),
    );
  }
}
