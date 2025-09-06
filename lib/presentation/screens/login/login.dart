import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:money_manager_app/presentation/screens/navi_screen/navi_screen.dart';
import 'package:money_manager_app/utils/color.dart';

import '../../../data/storage/secure_storage.dart';
import '../../../domain/state/api_state.dart';
import '../../../provider/service_providers/service_provider.dart';
import '../../../utils/app_utils.dart';
import '../../widgets/comon_widget/custom_text_form.dart';
import '../../widgets/comon_widget/value_listener.dart';

class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  final formKey = GlobalKey<FormState>();
  ValueNotifier<bool> isPasswordVisible = ValueNotifier(true);
  ValueNotifier<bool> isRememberUser = ValueNotifier(false);
  final TextEditingController passwordCtrl = TextEditingController();
  final TextEditingController emailCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    ref.listen(authProviderService, (_, state) {
      if (state is LoadingState) {
        AppUtils.emptyDialog(context, const CircularProgressIndicator());
      }
      if (state is SuccessState) {
        Navigator.pop(context);
        //Store Token in local Secure Storage
        MySecureStorage.shared.addValue("token", state.data["accessToken"]);
        AppUtils.showSnackBar("Login Successful", StatusColor.success, context);
        Get.off(() => MainScreen());
      }
      if (state is ErrorState) {
        Navigator.pop(context);
        AppUtils.showSnackBar(state.error["message"], StatusColor.error, context);
      }
      if (state is OtherState) {
        Navigator.pop(context);
        AppUtils.showSnackBar("Other State Error", StatusColor.error, context);
      }
    });
    return Scaffold(
      body: SingleChildScrollView(
        child: Stack(
          children: [
            Container(
              margin: EdgeInsets.only(bottom: size.height / 2),
              height: size.height / 5 * 2.1,
              decoration: BoxDecoration(
                color: primary,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(40),
                  bottomRight: Radius.circular(40),
                ),
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 130),
                Center(
                  child: Image.asset(
                    'assets/images/wallet.png',
                    width: 60,
                    height: 60,
                    // scale: 0.1,
                  ),
                ),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Money",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 30,
                      ),
                    ),
                    Text("Tracker", style: TextStyle(fontSize: 30, color: Colors.grey.shade400)),
                  ],
                ),
                SizedBox(height: 30),
                Form(
                  key: formKey,
                  child: Center(
                    child: SizedBox(
                      height: MediaQuery.of(context).size.height * 0.3,
                      child: Card(
                        elevation: 5,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 16),
                          width: MediaQuery.of(context).size.width * 0.85,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Center(child: Text('Login', style: TextStyle(fontSize: 16))),
                              CustomTextForm(
                                tec: emailCtrl,
                                maxLines: 1,
                                label: "email",
                                suffixIcon: Icon(Icons.email_outlined),
                                validator: (val) =>
                                    (val == null || val.isEmpty) ? "Required Email" : null,
                              ),
                              ValueListener(
                                valueListenable: isPasswordVisible,
                                child: (val) {
                                  return CustomTextForm(
                                    tec: passwordCtrl,
                                    obscure: true,
                                    maxLines: 1,
                                    label: "password",
                                    suffixIcon: IconButton(
                                      icon: isPasswordVisible.value
                                          ? const Icon(Icons.visibility_off_outlined)
                                          : const Icon(Icons.visibility),
                                      onPressed: () {
                                        isPasswordVisible.value = !isPasswordVisible.value;
                                      },
                                    ),
                                    validator: (val) =>
                                        (val == null || val.isEmpty) ? "Required Password" : null,
                                  );
                                },
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  ValueListener(
                                    valueListenable: isRememberUser,
                                    child: (val) {
                                      return Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Checkbox(
                                            value: isRememberUser.value,
                                            onChanged: (newValue) {
                                              isRememberUser.value = newValue!;
                                            },
                                          ),
                                          Text('Remember me'),
                                        ],
                                      );
                                    },
                                  ),
                                  GestureDetector(
                                    onTap: () {
                                      if (!formKey.currentState!.validate()) {
                                        null;
                                      }
                                      ref
                                          .read(authProviderService.notifier)
                                          .login(emailCtrl.text, passwordCtrl.text);
                                    },
                                    child: Container(
                                      width: MediaQuery.of(context).size.width * 0.22,
                                      height: MediaQuery.of(context).size.height * 0.0575,
                                      padding: EdgeInsets.all(15),
                                      alignment: Alignment.center,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(5),
                                        color: primary,
                                      ),
                                      child: Text(
                                        'Login',
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 12,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
