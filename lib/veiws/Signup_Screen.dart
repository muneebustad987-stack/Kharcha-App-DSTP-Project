import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:my_kharcha/constants/app_colors_ext.dart';
import 'package:my_kharcha/constants/controller/Signup_controller.dart';

import 'LoginScreen.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  InputDecoration _fieldDecoration(
    BuildContext context, {
    required String hint,
    Color? fill,
    Color? borderColor,
    Widget? suffix,
  }) {
    return InputDecoration(
      fillColor: fill ?? context.colors.bottomNavBarBg,
      filled: true,
      hintText: hint,
      hintStyle: GoogleFonts.plusJakartaSans(color: context.colors.greyTxt),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.0),
        borderSide: BorderSide(color: borderColor ?? Colors.grey, width: 1.0),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.0),
        borderSide: BorderSide(color: context.colors.greyTxt, width: 2.0),
      ),
      border: const OutlineInputBorder(),
      suffixIcon: suffix,
    );
  }

  @override
  Widget build(BuildContext context) {
    final c = Get.put(SignupController());

    Future<void> onCreateAccount() async {
      FocusScope.of(context).unfocus();
      c.isLoading.value = true;
      await Future.delayed(const Duration(seconds: 2));
      c.isLoading.value = false;
      if (!context.mounted) return;
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const LoginPage()),
      );
    }

    return Scaffold(
      backgroundColor: context.colors.appBg,
      body: SingleChildScrollView(
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 10,
                  ),
                  margin: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: context.colors.bottomNavBarBg,
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: Icon(
                    Icons.arrow_back_ios,
                    color: context.colors.blackTxt,
                    size: 25,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(10.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Create your account",
                      style: GoogleFonts.plusJakartaSans(
                        color: context.colors.blackTxt,
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      "Back up your expenses and use Kharcha on all your devices.",
                      style: GoogleFonts.plusJakartaSans(
                        color: context.colors.greyTxt,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 20),

                    Text(
                      "Full name",
                      style: GoogleFonts.plusJakartaSans(
                        color: context.colors.greyTxt,
                        fontSize: 16,
                        fontWeight: FontWeight.w200,
                      ),
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: c.nameController,
                      focusNode: c.nameFocus,
                      textInputAction: TextInputAction.next,
                      keyboardType: TextInputType.name,
                      textCapitalization: TextCapitalization.words,
                      onEditingComplete: () =>
                          FocusScope.of(context).requestFocus(c.emailFocus),
                      style: GoogleFonts.plusJakartaSans(
                        color: context.colors.greyTxt,
                      ),
                      decoration: _fieldDecoration(context, hint: "Your name"),
                    ),
                    const SizedBox(height: 20),

                    Text(
                      "Email",
                      style: GoogleFonts.plusJakartaSans(
                        color: context.colors.greyTxt,
                        fontSize: 16,
                        fontWeight: FontWeight.w200,
                      ),
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: c.emailController,
                      focusNode: c.emailFocus,
                      textInputAction: TextInputAction.next,
                      keyboardType: TextInputType.emailAddress,
                      onEditingComplete: () =>
                          FocusScope.of(context).requestFocus(c.passFocus),
                      style: TextStyle(color: context.colors.greyTxt),
                      decoration: _fieldDecoration(
                        context,
                        hint: "muneebsheikh@gmail.com",
                      ),
                    ),
                    const SizedBox(height: 20),

                    Text(
                      "Password",
                      style: GoogleFonts.plusJakartaSans(
                        color: context.colors.greyTxt,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Obx(
                      () => TextField(
                        controller: c.passController,
                        focusNode: c.passFocus,
                        obscureText: c.isProtected.value,
                        textInputAction: TextInputAction.done,
                        autofillHints: const [AutofillHints.newPassword],
                        onSubmitted: (_) => onCreateAccount(),
                        style: TextStyle(color: context.colors.greyTxt),
                        decoration: _fieldDecoration(
                          context,
                          hint: "Create a Password",
                          fill: context.colors.appBg,
                          borderColor: context.colors.greyTxt,
                          suffix: IconButton(
                            onPressed: c.changeObscure,
                            icon: Icon(
                              c.isProtected.value
                                  ? Icons.visibility_off_outlined
                                  : Icons.visibility_outlined,
                              color: context.colors.greyTxt,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),

                    Row(
                      children: [
                        Obx(
                          () => Checkbox(
                            activeColor: context.colors.greenBg,
                            value: c.isDone.value,
                            onChanged: c.toggleTerms,
                          ),
                        ),
                        Text(
                          "I agree to the",
                          style: GoogleFonts.plusJakartaSans(
                            color: context.colors.greyTxt,
                            fontSize: 15,
                          ),
                        ),
                        Text(
                          "Terms",
                          style: GoogleFonts.plusJakartaSans(
                            color: context.colors.blackTxt,
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        SizedBox(width: 3),
                        Text(
                          "and",
                          style: GoogleFonts.plusJakartaSans(
                            color: context.colors.greyTxt,
                            fontSize: 15,
                          ),
                        ),
                        SizedBox(width: 3),
                        Text(
                          "Privacy Policy.",
                          style: GoogleFonts.plusJakartaSans(
                            color: context.colors.blackTxt,
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      width: double.infinity,
                      height: 50,
                      child: Obx(
                        () => ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: context.colors.greenBg,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          onPressed: c.isLoading.value ? null : onCreateAccount,
                          child: c.isLoading.value
                              ? SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(
                                    color: context.colors.appBg,
                                    strokeWidth: 2,
                                  ),
                                )
                              : Text(
                                  "Create account",
                                  style: GoogleFonts.plusJakartaSans(
                                    color: context.colors.appBg,
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 30),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Already have an account?",
                          style: GoogleFonts.plusJakartaSans(
                            color: context.colors.greyTxt,
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const LoginPage(),
                              ),
                            );
                          },
                          child: Text(
                            "Log in",
                            style: GoogleFonts.plusJakartaSans(
                              color: context.colors.greenBg,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
