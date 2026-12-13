import 'package:flutter/material.dart';
import 'package:ponu_pricemoney/core/constants/app_strings.dart';
import 'package:ponu_pricemoney/features/product/product_screen.dart';
import 'package:ponu_pricemoney/features/profile_screen/profile_screen.dart';
import 'package:ponu_pricemoney/features/shopping_list/shopping_list_screen.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/CustomText.dart';
import 'home_screen.dart';

class BottomDrawerScreen extends StatefulWidget {
  const BottomDrawerScreen({super.key});

  @override
  State<BottomDrawerScreen> createState() => _BottomDrawerScreenState();
}

class _BottomDrawerScreenState extends State<BottomDrawerScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = const [
    HomeScreen(),
    ProductScreen(),
    ShoppingListScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _navItem(0, Icons.home_rounded, AppStrings.home),
                _navItem(1, Icons.inventory_2_outlined, AppStrings.products),
                _navItem(2, Icons.format_list_bulleted_rounded, AppStrings.list),
                _navItem(3, Icons.person_outline_rounded, AppStrings.profile),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _navItem(int index, IconData icon, String label) {
    final Color color = _currentIndex == index
        ? AppColors.primary
        : AppColors.textSecondary;

    return GestureDetector(
      onTap: () => setState(() => _currentIndex = index),
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: 70,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 24, color: color),
            const SizedBox(height: 4),
            CustomText.TextRegular(label, fontSize: 12.0, color: color),
          ],
        ),
      ),
    );
  }
}