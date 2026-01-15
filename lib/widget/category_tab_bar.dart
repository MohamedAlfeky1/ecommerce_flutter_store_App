import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../core/resources/app_color.dart';

class CategoryTabBar extends StatelessWidget {
  const CategoryTabBar({super.key, required this.tabName, required this.isSelected});

  final String tabName;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      alignment: Alignment.center,

      decoration: BoxDecoration(
        color: isSelected ? AppColor.secondary : Colors.transparent,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.black, width: 1),
      ),
      child: Text(
        tabName,
        style: TextStyle(
          color: isSelected ? Colors.white : Colors.black,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
