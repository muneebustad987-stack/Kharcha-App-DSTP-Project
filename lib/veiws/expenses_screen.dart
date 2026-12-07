import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:my_kharcha/constants/app_colors_ext.dart';
import 'package:my_kharcha/constants/controller/expenses_controller.dart';

class ExpensesScreen extends StatefulWidget {
  const ExpensesScreen({super.key});

  @override
  State<ExpensesScreen> createState() => _ExpensesScreenState();
}

class _ExpensesScreenState extends State<ExpensesScreen> {
  final ExpensesController controller = Get.put(ExpensesController());
  TextEditingController searchController = TextEditingController();
  FocusNode searchFocus = FocusNode();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.appBg,
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Expenses",
                  style: GoogleFonts.plusJakartaSans(
                    color: context.colors.blackTxt,
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                  ),
                ),

                SizedBox(height: 10),

                TextField(
                  controller: searchController,
                  textInputAction: TextInputAction.search,
                  focusNode: searchFocus,
                  keyboardType: TextInputType.text,
                  style: TextStyle(color: context.colors.greyTxt),
                  decoration: InputDecoration(
                    fillColor: context.colors.bottomNavBarBg,
                    filled: true,
                    prefixIcon: Icon(
                      Icons.search,
                      color: context.colors.greyTxt,
                    ),
                    hintText: "Search expenses",
                    hintStyle: TextStyle(color: context.colors.greyTxt),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.0),
                      borderSide: BorderSide(color: Colors.grey, width: 1.0),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.0),
                      borderSide: BorderSide(
                        color: context.colors.greyTxt,
                        width: 2.0,
                      ),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                  ),
                  onChanged: (value) {
                    controller.saveSearch(value);
                  },
                ),
                SizedBox(height: 15),
                Row(
                  children: [
                    Icon(
                      Icons.arrow_back_ios,
                      color: context.colors.greyTxt,
                      size: 18,
                    ),
                    Text(
                      controller.month,
                      style: GoogleFonts.plusJakartaSans(
                        color: context.colors.blackTxt,
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Icon(
                      Icons.arrow_forward_ios,
                      color: context.colors.greyTxt,
                      size: 18,
                    ),
                    Spacer(),
                    Text(
                      'Total ${controller.total}',
                      style: GoogleFonts.plusJakartaSans(
                        color: context.colors.greenBg,
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 15),
                SizedBox(
                  height: 42,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: controller.categories.length,
                    itemBuilder: (context, index) {
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            controller.selectCategory(index);
                          });
                        },
                        child: Container(
                          margin: EdgeInsets.only(right: 10),
                          padding: EdgeInsets.symmetric(
                            horizontal: 18,
                            vertical: 9,
                          ),
                          decoration: BoxDecoration(
                            color: controller.selectedIndex == index
                                ? context.colors.blackTxt
                                : context.colors.bottomNavBarBg,
                            borderRadius: BorderRadius.circular(30),
                            border: Border.all(color: context.colors.greyTxt),
                          ),
                          child: Center(
                            child: Text(
                              controller.categories[index],
                              style: GoogleFonts.plusJakartaSans(
                                color: controller.selectedIndex == index
                                    ? context.colors.bottomNavBarBg
                                    : context.colors.blackTxt,
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                SizedBox(height: 10),
                Row(
                  children: [
                    Text(
                      "Today",
                      style: GoogleFonts.plusJakartaSans(
                        color: context.colors.greyTxt,
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Spacer(),
                    Text(
                      "Rs 1,470",
                      style: GoogleFonts.plusJakartaSans(
                        color: context.colors.greyTxt,
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10),
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(18.0),
                  decoration: BoxDecoration(
                    color: context.colors.bottomNavBarBg,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: context.colors.appBg),
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Container(
                            height: 44,
                            width: 44,
                            padding: EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: Color(0xFFFFF0D8),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Icon(
                              controller.expensesList[0]['icon'],
                              color: Colors.orange,
                              size: 25,
                            ),
                          ),
                          SizedBox(width: 10),
                          Column(
                            children: [
                              Text(
                                controller.expensesList[0]['title'],
                                style: GoogleFonts.plusJakartaSans(
                                  color: context.colors.blackTxt,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                controller.expensesList[0]['subtitle'],
                                style: GoogleFonts.plusJakartaSans(
                                  color: context.colors.blackTxt,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ],
                          ),
                          Spacer(),
                          Text(
                            controller.expensesList[0]['amount'],
                            style: GoogleFonts.plusJakartaSans(
                              color: context.colors.blackTxt,
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                      Divider(
                        color: context.colors.greyTxt,
                        indent: 5,
                        endIndent: 5,
                        thickness: 0.5,
                      ),
                      Row(
                        children: [
                          Container(
                            height: 44,
                            width: 44,
                            padding: EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: Color(0xFFE0EDFF),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Icon(
                              controller.expensesList[1]['icon'],
                              color: Colors.blue,
                              size: 25,
                            ),
                          ),
                          SizedBox(width: 10),
                          Column(
                            children: [
                              Text(
                                controller.expensesList[1]['title'],
                                style: GoogleFonts.plusJakartaSans(
                                  color: context.colors.blackTxt,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                controller.expensesList[1]['subtitle'],
                                style: GoogleFonts.plusJakartaSans(
                                  color: context.colors.blackTxt,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ],
                          ),
                          Spacer(),
                          Text(
                            controller.expensesList[1]['amount'],
                            style: GoogleFonts.plusJakartaSans(
                              color: context.colors.blackTxt,
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 10),
                Row(
                  children: [
                    Text(
                      "Yesterday",
                      style: GoogleFonts.plusJakartaSans(
                        color: context.colors.greyTxt,
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Spacer(),
                    Text(
                      "Rs 4,140",
                      style: GoogleFonts.plusJakartaSans(
                        color: context.colors.greyTxt,
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10),
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(18.0),
                  decoration: BoxDecoration(
                    color: context.colors.bottomNavBarBg,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: context.colors.appBg),
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Container(
                            height: 44,
                            width: 44,
                            padding: EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: Color(0xFFFFE3E1),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Icon(
                              controller.expensesList[2]['icon'],
                              color: Colors.red,
                              size: 25,
                            ),
                          ),
                          SizedBox(width: 10),
                          Column(
                            children: [
                              Text(
                                controller.expensesList[2]['title'],
                                style: GoogleFonts.plusJakartaSans(
                                  color: context.colors.blackTxt,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                controller.expensesList[2]['subtitle'],
                                style: GoogleFonts.plusJakartaSans(
                                  color: context.colors.blackTxt,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ],
                          ),
                          Spacer(),
                          Text(
                            controller.expensesList[2]['amount'],
                            style: GoogleFonts.plusJakartaSans(
                              color: context.colors.blackTxt,
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                      Divider(
                        color: context.colors.greyTxt,
                        indent: 5,
                        endIndent: 5,
                        thickness: 0.5,
                      ),
                      Row(
                        children: [
                          Container(
                            height: 44,
                            width: 44,
                            padding: EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: Color(0xFFFCE1F0),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Icon(
                              controller.expensesList[3]['icon'],
                              color: Colors.pink,
                              size: 25,
                            ),
                          ),
                          SizedBox(width: 10),
                          Column(
                            children: [
                              Text(
                                controller.expensesList[3]['title'],
                                style: GoogleFonts.plusJakartaSans(
                                  color: context.colors.blackTxt,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                controller.expensesList[3]['subtitle'],
                                style: GoogleFonts.plusJakartaSans(
                                  color: context.colors.blackTxt,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ],
                          ),
                          Spacer(),
                          Text(
                            controller.expensesList[3]['amount'],
                            style: GoogleFonts.plusJakartaSans(
                              color: context.colors.blackTxt,
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 10),
                Row(
                  children: [
                    Text(
                      "28 Sep",
                      style: GoogleFonts.plusJakartaSans(
                        color: context.colors.greyTxt,
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Spacer(),
                    Text(
                      "Rs 9,000",
                      style: GoogleFonts.plusJakartaSans(
                        color: context.colors.greyTxt,
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10),
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(18.0),
                  decoration: BoxDecoration(
                    color: context.colors.bottomNavBarBg,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: context.colors.appBg),
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Container(
                            height: 44,
                            width: 44,
                            padding: EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: Color(0xFFEDE2FF),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Icon(
                              controller.expensesList[4]['icon'],
                              color: Colors.purple,
                              size: 25,
                            ),
                          ),
                          SizedBox(width: 10),
                          Column(
                            children: [
                              Text(
                                controller.expensesList[4]['title'],
                                style: GoogleFonts.plusJakartaSans(
                                  color: context.colors.blackTxt,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                controller.expensesList[4]['subtitle'],
                                style: GoogleFonts.plusJakartaSans(
                                  color: context.colors.blackTxt,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ],
                          ),
                          Spacer(),
                          Text(
                            controller.expensesList[4]['amount'],
                            style: GoogleFonts.plusJakartaSans(
                              color: context.colors.blackTxt,
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                      Divider(
                        color: context.colors.greyTxt,
                        indent: 5,
                        endIndent: 5,
                        thickness: 0.5,
                      ),
                      Row(
                        children: [
                          Container(
                            height: 44,
                            width: 44,
                            padding: EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: Color.fromRGBO(213, 243, 239, 1),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Icon(
                              controller.expensesList[5]['icon'],
                              color: Colors.greenAccent,
                              size: 25,
                            ),
                          ),
                          SizedBox(width: 10),
                          Column(
                            children: [
                              Text(
                                controller.expensesList[5]['title'],
                                style: GoogleFonts.plusJakartaSans(
                                  color: context.colors.blackTxt,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                controller.expensesList[5]['subtitle'],
                                style: GoogleFonts.plusJakartaSans(
                                  color: context.colors.greyTxt,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ],
                          ),
                          Spacer(),
                          Text(
                            controller.expensesList[5]['amount'],
                            style: GoogleFonts.plusJakartaSans(
                              color: context.colors.blackTxt,
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
