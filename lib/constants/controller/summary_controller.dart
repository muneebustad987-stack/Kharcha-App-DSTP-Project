import 'dart:convert';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';


class SummaryController extends GetxController {
  List<Map<String, dynamic>> SummaryList = [
    {'name': 'Bills', 'value': 32.0, 'color': Color(0xFF8956F5)},
    {'name': 'Food', 'value': 29.0, 'color': Color(0xFFFFA000)},
    {'name': 'Transport', 'value': 13.0, 'color': Color(0xFF3985FF)},
    {'name': 'Shopping', 'value': 12.0, 'color': Color(0xFFE83E91)},
    {'name': 'Health', 'value': 6.0, 'color': Color(0xFFFF414D)},
    {'name': 'Fun', 'value': 8.0, 'color': Color(0xFF12BFA5)},
  ];

  int selectedIndex = 1;
  List<String> items = ["Week", "Month", "Year"];

  Future<void> mySummaryList() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> jsonList = SummaryList.map((e) => jsonEncode(e)).toList();
    await prefs.setStringList("SummaryData", jsonList);
  }

  Future<void> mySummaryListToTaskModel() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String>? stringList = prefs.getStringList("SummaryData");
    if (stringList != null && stringList.isNotEmpty) {
      var mapList = stringList.map((e) => jsonDecode(e)).toList();
      SummaryList = mapList.map((e) => Map<String, dynamic>.from(e)).toList();
    } else {
      await mySummaryList();
    }
  }

  @override
  void onInit() {
    super.onInit();
    mySummaryListToTaskModel();
  }
}