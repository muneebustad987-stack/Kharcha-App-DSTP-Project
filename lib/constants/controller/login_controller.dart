import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_kharcha/veiws/HomeScreen.dart';
import 'package:my_kharcha/veiws/Signup_Screen.dart';
import 'package:my_kharcha/veiws/bottom_navbar.dart';

class LoginController extends GetxController {
  final RxBool isProtected = true.obs;
  final RxBool isLoading = false.obs;

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passController = TextEditingController();
  final FocusNode emailFocus = FocusNode();
  final FocusNode passFocus = FocusNode();

  @override
  void onClose() {
    emailController.dispose();
    passController.dispose();
    emailFocus.dispose();
    passFocus.dispose();
    super.onClose();
  }

  void changeObscure() {
    isProtected.value = !isProtected.value;
  }

  void onEmailFocus() => passFocus.requestFocus();

  void onForgotPassword() => passController.clear();

  Future<void> login() async {
    if (isLoading.value) return;
    isLoading.value = true;
    await Future.delayed(const Duration(seconds: 3));
    Get.snackbar(
      'Welcome Back',
      'Muneeb Sheikh',
      snackPosition: SnackPosition.TOP,
      margin: const EdgeInsets.all(12),
      borderRadius: 15,
    );

    Get.to(() => const HomeScreen());
    isLoading.value = false;
    Get.to(() => const DashboardScreen());
  }

  Future<void> GoogleSignIn() async {
    await Future.delayed(const Duration(seconds: 2));
    Get.snackbar(
      'Create account',
      'please click the create account button',
      snackPosition: SnackPosition.TOP,
      margin: const EdgeInsets.all(12),
      borderRadius: 15,
    );
  }

  void goToSignup() => Get.to(() => const SignupScreen());
}
