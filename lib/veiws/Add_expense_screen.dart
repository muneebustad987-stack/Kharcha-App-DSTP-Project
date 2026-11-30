import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:my_kharcha/constants/app_colors_ext.dart';
import 'package:my_kharcha/veiws/Edit_expenses.dart';
import 'package:my_kharcha/veiws/HomeScreen.dart';

class AddExpenseScreen extends StatefulWidget {
  const AddExpenseScreen({super.key});

  @override
  State<AddExpenseScreen> createState() => _AddExpenseScreenState();
}

class _AddExpenseScreenState extends State<AddExpenseScreen> {
  bool isLoading = false;

  TextEditingController priceController = TextEditingController();
  FocusNode priceFocus = FocusNode();

  String selectedCategory = "Food";
  IconData selectedCategoryIcon = Icons.restaurant;
  Color selectedCategoryColor = Colors.orange;

  Future<void> showCategorySheet() async {
    String tempCategory = selectedCategory;

    final result = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: context.colors.bottomNavBarBg,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            return Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    height: 4,
                    width: 40,
                    decoration: BoxDecoration(
                      color: context.colors.bottomNavBarBg,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),

                  SizedBox(height: 10),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Choose category",
                        style: GoogleFonts.plusJakartaSans(
                          color: context.colors.blackTxt,
                          fontSize: 20,
                          
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      IconButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const AddExpenseScreen(),
                            ),
                          );
                        },
                        icon: const Icon(Icons.close, size: 18),
                      ),
                    ],
                  ),
                  GridView(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      crossAxisSpacing: 8,
                      mainAxisSpacing: 8,
                      childAspectRatio: 1.15,
                    ),
                    children: [
                      categoryItem(
                        "Food",
                        Icons.restaurant,
                        Colors.orange,
                        tempCategory,
                        (value) {
                          setSheetState(() {
                            tempCategory = value;
                          });
                        },
                      ),

                      categoryItem(
                        "Transport",
                        Icons.directions_car,
                        Colors.blue,
                        tempCategory,
                        (value) {
                          setSheetState(() {
                            tempCategory = value;
                          });
                        },
                      ),

                      categoryItem(
                        "Bills",
                        Icons.receipt_long,
                        Colors.purple,
                        tempCategory,
                        (value) {
                          setSheetState(() {
                            tempCategory = value;
                          });
                        },
                      ),

                      categoryItem(
                        "Shopping",
                        Icons.shopping_bag_outlined,
                        Colors.pink,
                        tempCategory,
                        (value) {
                          setSheetState(() {
                            tempCategory = value;
                          });
                        },
                      ),

                      categoryItem(
                        "Health",
                        Icons.favorite_outline,
                        Colors.red,
                        tempCategory,
                        (value) {
                          setSheetState(() {
                            tempCategory = value;
                          });
                        },
                      ),

                      categoryItem(
                        "Fun",
                        Icons.stars,
                        Colors.teal,
                        tempCategory,
                        (value) {
                          setSheetState(() {
                            tempCategory = value;
                          });
                        },
                      ),

                      categoryItem(
                        "Education",
                        Icons.menu_book,
                        Colors.green,
                        tempCategory,
                        (value) {
                          setSheetState(() {
                            tempCategory = value;
                          });
                        },
                      ),

                      categoryItem(
                        "Other",
                        Icons.more_horiz,
                        Colors.blueGrey,
                        tempCategory,
                        (value) {
                          setSheetState(() {
                            tempCategory = value;
                          });
                        },
                      ),

                      categoryItem(
                        "New",
                        Icons.add,
                        Colors.teal,
                        tempCategory,
                        (value) {
                          setSheetState(() {
                            tempCategory = value;
                          });
                        },
                      ),
                    ],
                  ),

                  SizedBox(height: 14),

                  SizedBox(
                    width: double.infinity,
                    height: 46,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context, tempCategory);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: context.colors.greenBg,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: Text(
                        "Done",
                        style: GoogleFonts.plusJakartaSans(
                          fontWeight: FontWeight.w700,
                          fontSize: 17,
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: 5),
                ],
              ),
            );
          },
        );
      },
    );

    if (result != null) {
      setState(() {
        selectedCategory = result;

        if (result == "Food") {
          selectedCategoryIcon = Icons.restaurant;
          selectedCategoryColor = Colors.orange;
        } else if (result == "Transport") {
          selectedCategoryIcon = Icons.directions_car;
          selectedCategoryColor = Colors.blue;
        } else if (result == "Bills") {
          selectedCategoryIcon = Icons.receipt_long;
          selectedCategoryColor = Colors.purple;
        } else if (result == "Shopping") {
          selectedCategoryIcon = Icons.shopping_bag;
          selectedCategoryColor = Colors.pink;
        } else if (result == "Health") {
          selectedCategoryIcon = Icons.favorite;
          selectedCategoryColor = Colors.red;
        } else if (result == "Fun") {
          selectedCategoryIcon = Icons.stars;
          selectedCategoryColor = Colors.teal;
        } else if (result == "Education") {
          selectedCategoryIcon = Icons.menu_book;
          selectedCategoryColor = Colors.green;
        } else if (result == "Other") {
          selectedCategoryIcon = Icons.more_horiz;
          selectedCategoryColor = Colors.blueGrey;
        } else if (result == "New") {
          selectedCategoryIcon = Icons.add;
          selectedCategoryColor = Colors.green;
        }
      });
    }
  }

  Widget categoryItem(
    String name,
    IconData icon,
    Color color,
    String selected,
    Function(String) onTap,
  ) {
    bool isSelected = selected == name;

    return GestureDetector(
      onTap: () {
        onTap(name);
      },
      child: Container(
        decoration: BoxDecoration(
          color: isSelected
              ? color.withValues(alpha: 0.12)
              : context.colors.appBg,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? context.colors.greenBg : Colors.grey.shade400,
          ),
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, color: color, size: 25),
                SizedBox(height: 15),
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),

            if (isSelected)
              Positioned(
                top: 4,
                right: 4,
                child: Icon(
                  Icons.check_circle,
                  color: context.colors.greenBg,
                  size: 20,
                ),
              ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.appBg,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const HomeScreen(),
                      ),
                    );
                  },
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
                      Icons.cancel_rounded,
                      color: context.colors.blackTxt,
                      size: 25,
                    ),
                  ),
                ),

                SizedBox(width: 50),

                Column(
                  children: [
                    Align(
                      alignment: Alignment.topCenter,
                      child: Text(
                        "Add expense",
                        style: GoogleFonts.plusJakartaSans(
                          color: context.colors.blackTxt,
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),

            SizedBox(height: 10),

            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Align(
                    alignment: Alignment.topCenter,
                    child: Text(
                      "Amount",
                      style: GoogleFonts.plusJakartaSans(
                        color: context.colors.greyTxt,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "Rs.",
                      style: GoogleFonts.plusJakartaSans(
                        color: context.colors.greyTxt,
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                      ),
                    ),

                    SizedBox(
                      width: (priceController.text.length * 15.0 + 30).clamp(
                        150.0,
                        300.0,
                      ),
                      child: TextField(
                        controller: priceController,
                        textInputAction: TextInputAction.next,
                        focusNode: priceFocus,
                        onChanged: (value) {
                          setState(() {});
                        },
                        keyboardType: TextInputType.number,
                        style: GoogleFonts.plusJakartaSans(
                          color: context.colors.blackTxt,
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                        ),
                        decoration: InputDecoration(
                          fillColor: Colors.transparent,
                          filled: true,
                          hintText: "Enter Amount",
                          hintStyle: TextStyle(color: context.colors.greyTxt),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(
                              color: Colors.transparent,
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(
                              color: Colors.transparent,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 10),

            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12.0),
                decoration: BoxDecoration(
                  color: context.colors.bottomNavBarBg,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: Column(
                  children: [
                    
                    GestureDetector(
                      onTap: showCategorySheet,
                      child: Row(
                        children: [
                          Text(
                            "Category",
                            style: GoogleFonts.plusJakartaSans(
                              color: context.colors.greyTxt,
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                            ),
                          ),

                          const SizedBox(width: 10),

                          Container(
                            height: 32,
                            width: 32,
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: selectedCategoryColor.withValues(
                                alpha: 0.12,
                              ),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Icon(
                              selectedCategoryIcon,
                              color: selectedCategoryColor,
                              size: 13,
                            ),
                          ),

                          const SizedBox(width: 10),

                          Text(
                            selectedCategory,
                            style: GoogleFonts.plusJakartaSans(
                              color: context.colors.blackTxt,
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
                            ),
                          ),

                          Spacer(),

                          Icon(
                            Icons.arrow_forward_ios,
                            color: context.colors.greyTxt,
                            size: 18,
                          ),
                        ],
                      ),
                    ),

                    Divider(
                      color: context.colors.greyTxt,
                      indent: 5,
                      endIndent: 5,
                      thickness: 0.5,
                    ),

                    Row(
                      children: [
                        Text(
                          "Date",
                          style: GoogleFonts.plusJakartaSans(
                            color: context.colors.greyTxt,
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                          ),
                        ),

                        SizedBox(width: 20),

                        Text(
                          "Today, 2 Oct 2026",
                          style: GoogleFonts.plusJakartaSans(
                            color: context.colors.blackTxt,
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                          ),
                        ),

                        Spacer(),

                        Icon(
                          Icons.arrow_forward_ios,
                          color: context.colors.greyTxt,
                          size: 18,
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
                        Text(
                          "Note",
                          style: GoogleFonts.plusJakartaSans(
                            color: context.colors.greyTxt,
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                          ),
                        ),

                        SizedBox(width: 20),

                        Text(
                          "lunch with Muneeb",
                          style: GoogleFonts.plusJakartaSans(
                            color: context.colors.blackTxt,
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                          ),
                        ),

                        Spacer(),

                        Icon(
                          Icons.arrow_forward_ios,
                          color: context.colors.greyTxt,
                          size: 18,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            Spacer(),

            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              width: double.infinity,
              height: 60,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: context.colors.greenBg,
                  shape: RoundedRectangleBorder(
                    side: BorderSide(
                      color: context.colors.greenBg,
                    ),
                    borderRadius: BorderRadiusGeometry.circular(18),
                  )
                ),

                onPressed: () async {
                  await showCategorySheet();

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const EditExpenses(),
                    ),
                  );
                },

                child: isLoading
                    ? const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [],
                      )
                    : Text(
                        "Save expense",
                        style: GoogleFonts.plusJakartaSans(
                          color: context.colors.appBg,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
