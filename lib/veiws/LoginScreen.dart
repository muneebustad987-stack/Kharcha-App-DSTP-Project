import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_kharcha/constants/app_colors_ext.dart';
import 'package:my_kharcha/constants/controller/login_controller.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  @override
  Widget build(BuildContext context) {
    var controller = Get.put(LoginController());

    return Scaffold(
      backgroundColor: context.colors.appBg,
      body: SingleChildScrollView(
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: EdgeInsets.only(
                  top: 20,
                  bottom: 20,
                  left: 20,
                  right: 20,
                ),
                margin: EdgeInsets.all(25),
                decoration: BoxDecoration(
                  color: context.colors.greenBg,
                  borderRadius: BorderRadius.circular(22),
                ),
                child: Image.asset(
                  "assets/wallet.png",
                  height: 35,
                  width: 40,
                  color: context.colors.appBg,
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                      "Welcome back",
                      style: GoogleFonts.plusJakartaSans(
                        color: context.colors.blackTxt,
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      "Log in to see your expenses on any device.",
                      style: TextStyle(color: Colors.grey, fontSize: 16),
                    ),
                    SizedBox(height: 20),
                    Text(
                      "Email",
                      style: GoogleFonts.plusJakartaSans(
                        color: context.colors.greyTxt,
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    SizedBox(height: 10),
                    TextField(
                      controller: controller.emailController,
                      textInputAction: TextInputAction.next,
                      focusNode: controller.emailFocus,
                      onEditingComplete: controller.onEmailFocus,
                      keyboardType: TextInputType.emailAddress,
                      enableSuggestions: true,
                      style: TextStyle(color: context.colors.greyTxt),
                      decoration: InputDecoration(
                        fillColor: context.colors.bottomNavBarBg,
                        filled: true,

                        hintText: "muneebsheikh@gmail.com",
                        hintStyle: TextStyle(color: context.colors.greyTxt),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12.0),
                          borderSide: const BorderSide(
                            color: Colors.grey,
                            width: 1.0,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12.0),
                          borderSide: BorderSide(
                            color: context.colors.greyTxt,
                            width: 2.0,
                          ),
                        ),
                        border: const OutlineInputBorder(),
                      ),
                    ),
                    SizedBox(height: 20),
                    Text(
                      "Password",
                      style: GoogleFonts.plusJakartaSans(
                        color: context.colors.greyTxt,
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    SizedBox(height: 10),
                    Obx(
                      () => TextField(
                        controller: controller.passController,
                        obscureText: controller.isProtected.value,
                        focusNode: controller.passFocus,
                        autofillHints: const [AutofillHints.password],
                        style: TextStyle(color: context.colors.greyTxt),
                        decoration: InputDecoration(
                          fillColor: context.colors.appBg,
                          filled: true,
                          hintText: "Enter Your Password",
                          hintStyle: TextStyle(color: context.colors.greyTxt),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12.0),
                            borderSide: BorderSide(
                              color: context.colors.greyTxt,
                              width: 1.0,
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12.0),
                            borderSide: BorderSide(
                              color: context.colors.greyTxt,
                              width: 2.0,
                            ),
                          ),
                          border: const OutlineInputBorder(),
                          suffixIcon: IconButton(
                            onPressed: controller.changeObscure,
                            icon: controller.isProtected.value
                                ? Icon(
                                    Icons.visibility_off_outlined,
                                    color: context.colors.greyTxt,
                                  )
                                : Icon(
                                    Icons.visibility_outlined,
                                    color: context.colors.greyTxt,
                                  ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    Align(
                      alignment: Alignment.topRight,
                      child: TextButton(
                        onPressed: controller.onForgotPassword,
                        child: Text(
                          "Forgot password?",
                          style: GoogleFonts.sarabun(
                            color: context.colors.greenBg,
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 20),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: context.colors.greenBg,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadiusGeometry.circular(15),
                          ),
                        ),
                        onPressed: controller.login,
                        child: Obx(
                          () => controller.isLoading.value
                              ? Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    SizedBox(
                                      width: 20,
                                      height: 20,
                                      child: CircularProgressIndicator(
                                        color: context.colors.appBg,
                                        strokeWidth: 2,
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Text(
                                      "Signing...",
                                      style: GoogleFonts.plusJakartaSans(
                                        color: context.colors.appBg,
                                        fontSize: 20,
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                  ],
                                )
                              : Text(
                                  "LOGIN",
                                  style: GoogleFonts.plusJakartaSans(
                                    color: context.colors.appBg,
                                    fontSize: 20,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: Divider(
                            color: context.colors.greyTxt,
                            thickness: 1,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12.0),
                          child: Text(
                            'or',
                            style: GoogleFonts.plusJakartaSans(
                              color: context.colors.blackTxt,
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        Expanded(
                          child: Divider(
                            color: context.colors.greyTxt,
                            thickness: 1,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 10),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: context.colors.bottomNavBarBg,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadiusGeometry.circular(15),
                          ),
                        ),
                        onPressed: controller.GoogleSignIn,
                        child: Text(
                          "Continue With Google",
                          style: GoogleFonts.plusJakartaSans(
                            color: context.colors.blackTxt,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "New to Kharcha? ",
                          style: GoogleFonts.plusJakartaSans(
                            color: context.colors.greyTxt,
                            fontSize: 15,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        TextButton(
                          onPressed: controller.goToSignup,
                          child: Text(
                            "Create account",
                            style: GoogleFonts.plusJakartaSans(
                              color: context.colors.greenBg,
                              fontWeight: FontWeight.w800,
                              fontSize: 15,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 10),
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
