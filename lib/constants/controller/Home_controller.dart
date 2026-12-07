import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomeController extends GetxController {
  List<Map<String, dynamic>> myList = [
    {
      'title': 'Biryani lunch',
      'subtitle': 'Food · Today, 1:15 PM',
      'amount': 'Rs 850',
      'icon': Icons.restaurant,
      'iconColor': Colors.orange,
      'bgColor': Color(0xFFFFF0D8),
    },
    {
      'title': 'Careem ride',
      'subtitle': 'Transport · Today, 9:40 AM',
      'amount': 'Rs 620',
      'icon': Icons.directions_car,
      'iconColor': Colors.blue,
      'bgColor': Color(0xFFE0EDFF),
    },
    {
      'title': 'Pharmacy',
      'subtitle': 'Health · Yesterday',
      'amount': 'Rs 940',
      'icon': Icons.favorite_border,
      'iconColor': Colors.red,
      'bgColor': Color(0xFFFFE3E1),
    },
    {
      'title': 'Daraz order',
      'subtitle': 'Shopping · Yesterday',
      'amount': 'Rs 3,200',
      'icon': Icons.shopping_bag_outlined,
      'iconColor': Colors.pink,
      'bgColor': Color(0xFFFCE1F0),
    },
    {
      'title': 'K-Electric bill',
      'subtitle': 'Bills · 28 Sep',
      'amount': 'Rs 7,400',
      'icon': Icons.receipt_long,
      'iconColor': Colors.deepPurple,
      'bgColor': Color(0xFFEDE2FF),
    },
  ];

  Future<void> myExpensesList() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> jsonList = myList.map((e) => jsonEncode(e)).toList();
    await prefs.setStringList("HomeData", jsonList);
  }

  Future<void> myExpensesListToTaskModel() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();

    List<String>? stringList = prefs.getStringList("HomeData");

    if (stringList != null && stringList.isNotEmpty) {
      var mapList = stringList.map((e) => jsonDecode(e)).toList();

      myList = mapList.map((e) => Map<String, dynamic>.from(e)).toList();
    } else {
      await myExpensesList();
    }

    update();
  }

  @override
  void onInit() {
    super.onInit();
    myExpensesList();
  }
}
