import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SignupController extends GetxController {
  RxBool isLoading = false.obs;
  RxBool isProtected = true.obs;
  RxBool isDone = false.obs;

  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passController = TextEditingController();

  FocusNode nameFocus = FocusNode();
  FocusNode emailFocus = FocusNode();
  FocusNode passFocus = FocusNode();

  void changeObscure() {
    isProtected.value = !isProtected.value;
  }

  void toggleTerms(bool? value) => isDone.value = value ?? false;

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    passController.dispose();
    nameFocus.dispose();
    emailFocus.dispose();
    passFocus.dispose();
    super.onClose();
  }
}
