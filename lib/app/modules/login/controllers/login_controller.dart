import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class LoginController extends GetxController {
  final formKey = GlobalKey<FormState>();
  final phoneNumberController = TextEditingController();
  final passwordController = TextEditingController();

  final isLoading = false.obs;
  final isObscure = true.obs;

  @override
  void onClose() {
    super.onClose();
    phoneNumberController.dispose();
    passwordController.dispose();
  }

  void togglePasswordVisibility() => isObscure.value = !isObscure.value;

  Future<void> login() async {
    if (isLoading.value) return;
    if (!formKey.currentState!.validate()) return;

    isLoading.value = true;

    try {
      final phoneNumber = phoneNumberController.text.trim();
      final password = passwordController.text;
    } finally {
      isLoading.value = false;
    }
  }
}
