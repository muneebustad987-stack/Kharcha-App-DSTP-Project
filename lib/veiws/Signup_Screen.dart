import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:my_kharcha/constants/app_colors_ext.dart';

import 'LoginScreen.dart';

class SignupScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  bool isLoading = false;
  bool isProtected = true;
  bool isDone = false;
  TextEditingController emailController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController passController = TextEditingController();
  FocusNode emailFocus = FocusNode();
  FocusNode passFocus = FocusNode();
  FocusNode nameFocus = FocusNode();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.appBg,
      body: SingleChildScrollView(
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                },
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                  margin: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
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
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                      "Create your account",
                      style: GoogleFonts.plusJakartaSans(
                        color: context.colors.blackTxt,
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      "Back up your expenses and use Kharcha on all your devices.",
                      style: GoogleFonts.plusJakartaSans(
                        color: context.colors.greyTxt,
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(height: 20),
                    Text(
                      "Full name",
                      style: GoogleFonts.plusJakartaSans(
                        color: context.colors.greyTxt,
                        fontSize: 16,
                        fontWeight: FontWeight.w200,
                      ),
                    ),
                    SizedBox(height: 10),
                    TextField(
                      controller: nameController,
                      textInputAction: TextInputAction.next,
                      focusNode: nameFocus,
                      onTap: () {
                        setState(() {});
                      },
                      onEditingComplete: () {
                        FocusScope.of(context).requestFocus(passFocus);
                      },
                      keyboardType: TextInputType.emailAddress,
                      enableSuggestions: true,
                      style: GoogleFonts.plusJakartaSans(
                        color: context.colors.greyTxt,
                      ),
                      decoration: InputDecoration(
                        fillColor: context.colors.bottomNavBarBg,
                        filled: true,

                        hintText: "Your name",
                        hintStyle: GoogleFonts.plusJakartaSans(
                          color: context.colors.greyTxt,
                        ),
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
                      "Email",
                      style: GoogleFonts.plusJakartaSans(
                        color: context.colors.greyTxt,
                        fontSize: 16,
                        fontWeight: FontWeight.w200,
                      ),
                    ),
                    SizedBox(height: 10),
                    TextField(
                      controller: emailController,
                      textInputAction: TextInputAction.next,
                      focusNode: emailFocus,
                      onTap: () {
                        setState(() {});
                      },
                      onEditingComplete: () {
                        FocusScope.of(context).requestFocus(passFocus);
                      },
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
                      ),
                    ),
                    SizedBox(height: 10),
                    TextField(
                      obscureText: isProtected,
                      focusNode: passFocus,
                      autofillHints: const [AutofillHints.password],
                      style: TextStyle(color: context.colors.greyTxt),
                      decoration: InputDecoration(
                        fillColor: context.colors.appBg,
                        filled: true,
                        hintText: "Create a Password",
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
                          onPressed: () {
                            isProtected = !isProtected;
                            setState(() {});
                          },
                          icon: isProtected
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
                    SizedBox(height: 20),
                    Center(
                      child: Row(
                        children: [
                          Checkbox(
                            activeColor: context.colors.greenBg,
                            value: isDone,
                            onChanged: (isCheckedFlag) {
                              setState(() {
                                isDone = isCheckedFlag!;
                              });
                            },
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
                            borderRadius: BorderRadiusGeometry.circular(12),
                          ),
                        ),
                        onPressed: () async {
                          isLoading = true;
                          setState(() {});
                          await Future.delayed(Duration(seconds: 2));
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const LoginPage(),
                            ),
                          );
                          isLoading = true;
                          setState(() {});
                        },
                        child: isLoading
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
                                ],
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
                    SizedBox(height: 30),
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
