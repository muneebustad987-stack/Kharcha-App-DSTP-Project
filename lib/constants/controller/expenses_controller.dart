import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ExpensesController extends GetxController {
  int selectedIndex = 0;
  String searchText = '';
  String month = 'October 2026';
  String total = 'Rs 40,000';

  List<String> categories = [
    'All',
    'Food',
    'Transport',
    'Bills',
    'Shopping',
    'Entertainment',
    'Daraz order',
    'Cinema tickets',
  ];

  List<Map<String, dynamic>> expensesList = [
    {
      'title': 'Biryani lunch',
      'subtitle': 'Food.1:15 PM',
      'amount': 'Rs 850',
      'date': 'Today',
      'icon': Icons.restaurant,
      'iconColor': Colors.orange.value,
      'bgColor': const Color(0xFFFFF0D8).toARGB32(),
      'groupTotal': 'Rs 1,470',
    },
    {
      'title': 'Careem ride',
      'subtitle': 'Transport.9:40 AM',
      'amount': 'Rs 620',
      'date': 'Today',
      'icon': Icons.directions_car_outlined,
      'iconColor': Colors.blue.value,
      'bgColor': const Color(0xFFE0EDFF).toARGB32(),
      'groupTotal': 'Rs 1,470',
    },
    {
      'title': 'Pharmacy',
      'subtitle': 'Health.6:30 PM',
      'amount': 'Rs 940',
      'date': 'Yesterday',
      'icon': Icons.favorite_border,
      'iconColor': Colors.red.value,
      'bgColor': const Color(0xFFFFE3E1).toARGB32(),
      'groupTotal': 'Rs 4,140',
    },
    {
      'title': 'Daraz order',
      'subtitle': 'Shopping.2:10 PM',
      'amount': 'Rs 3,200',
      'date': 'Yesterday',
      'icon': Icons.shopping_bag_outlined,
      'iconColor': Colors.pink.value,
      'bgColor': const Color(0xFFFCE1F0).toARGB32(),
      'groupTotal': 'Rs 4,140',
    },
    {
      'title': 'K-Electric bill',
      'subtitle': 'Bills.11:00 AM',
      'amount': 'Rs 7,400',
      'date': '28 Sep',
      'icon': Icons.receipt_long,
      'iconColor': Colors.purple.value,
      'bgColor': const Color(0xFFEDE2FF).toARGB32(),
      'groupTotal': 'Rs 9,000',
    },
    {
      'title': 'Cinema tickets',
      'subtitle': 'Fun.8:00 PM',
      'amount': 'Rs 1,600',
      'date': '28 Sep',
      'icon': Icons.star_border_outlined,
      'iconColor': Colors.greenAccent.value,
      'bgColor': const Color.fromRGBO(213, 243, 239, 1).toARGB32(),
      'groupTotal': 'Rs 9,000',
    },
  ];

  Future<void> saveData() async {
    final prefs = await SharedPreferences.getInstance();

    Map<String, dynamic> data = {
      'selectedIndex': selectedIndex,
      'searchText': searchText,
      'month': month,
      'total': total,
      'categories': categories,
      'expensesList': expensesList,
    };

    await prefs.setString('ExpensesScreenData', jsonEncode(data));
  }

  Future<void> loadData() async {
    final prefs = await SharedPreferences.getInstance();
    String? savedData = prefs.getString('ExpensesScreenData');
    if (savedData != null) {Map<String, dynamic> data = jsonDecode(savedData);
      selectedIndex = data['selectedIndex'] ?? 0;
      searchText = data['searchText'] ?? '';
      month = data['month'] ?? 'October 2026';
      total = data['total'] ?? 'Rs 40,000';
      categories = List<String>.from(data['categories'] ?? categories);
      expensesList = List<Map<String, dynamic>>.from(
        (data['expensesList'] as List).map((e) => Map<String, dynamic>.from(e)),
      );
    } else {
      await saveData();
    }

    update();
  }

  Future<void> selectCategory(int index) async {
    selectedIndex = index;
    await saveData();
    update();
  }

  Future<void> saveSearch(String value) async {
    searchText = value;
    await saveData();
  }

  @override
  void onInit() {
    super.onInit();
    loadData();
  }
}
