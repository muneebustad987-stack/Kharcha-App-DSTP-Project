import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_kharcha/veiws/HomeScreen.dart';
import 'package:my_kharcha/veiws/Signup_Screen.dart';
import 'package:my_kharcha/veiws/bottom_navbar.dart';

class LoginController extends GetxController {
  // ---------------------------------------------------------------------------
  // Text & focus controllers (not reactive, they manage their own state)
  // ---------------------------------------------------------------------------
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passController = TextEditingController();
  final FocusNode emailFocus = FocusNode();
  final FocusNode passFocus = FocusNode();

  // ---------------------------------------------------------------------------
  // Reactive state
  // ---------------------------------------------------------------------------
  final RxBool isProtected = true.obs; // password hidden / visible
  final RxBool isLoading = false.obs; // login button loading state

  // ---------------------------------------------------------------------------
  // Lifecycle
  // ---------------------------------------------------------------------------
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
      'Success',
      'Logged in successfully',
      snackPosition: SnackPosition.TOP,
      margin: const EdgeInsets.all(12),
      borderRadius: 12,
      duration: const Duration(seconds: 2),
      icon: const Icon(Icons.check_circle, color: Colors.white),
    );

    Get.to(() => const HomeScreen());

    isLoading.value = false;

    Get.to(() => const DashboardScreen());
  }

  void onGoogleSignIn() {}
  void goToSignup() => Get.to(() => const SignupScreen());
}
