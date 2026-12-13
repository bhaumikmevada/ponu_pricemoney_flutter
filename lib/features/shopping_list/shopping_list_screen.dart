import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/CustomText.dart';

class ShoppingListScreen extends StatefulWidget {
  const ShoppingListScreen({super.key});

  @override
  State<ShoppingListScreen> createState() => _ShoppingListScreenState();
}

class _ShoppingListScreenState extends State<ShoppingListScreen> {
  final List<Map<String, dynamic>> _items = [
    {'name': 'Amul Milk 1 L', 'subtitle': 'Last ₹68', 'qty': 'x2', 'isPurchased': false},
    {'name': 'Fortune Oil 1 L', 'subtitle': 'Last ₹165', 'qty': 'x1', 'isPurchased': false},
    {'name': 'Tomatoes', 'subtitle': 'Free-text item', 'qty': '1 kg', 'isPurchased': false},
    {'name': 'Aashirvaad Atta 5 kg', 'subtitle': 'Last ₹265', 'qty': 'x1', 'isPurchased': true},
  ];

  @override
  Widget build(BuildContext context) {
    final int pending =
        _items.where((item) => item['isPurchased'] == false).length;

    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CustomText.TextSemiBold('Shopping list', fontSize: 24.0),
                  _badge('$pending pending', 20),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Add item button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: GestureDetector(
                onTap: () {
                  // TODO: Add item
                },
                child: Container(
                  height: 50,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: _cardDecoration(14),
                  child: Row(
                    children: [
                      Icon(Icons.add, color: AppColors.grey, size: 22),
                      const SizedBox(width: 10),
                      CustomText.TextRegular('Add item',
                          color: AppColors.grey, fontSize: 15.0),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // List
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                itemCount: _items.length,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (context, index) => _itemTile(_items[index]),
              ),
            ),

            // Bottom note
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
              child: Center(
                child: CustomText.TextRegular(
                  'Purchased item ko price record me convert kar sakte hain',
                  fontSize: 13.0,
                  color: AppColors.grey,
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _itemTile(Map<String, dynamic> item) {
    final bool isPurchased = item['isPurchased'];

    return GestureDetector(
      onTap: () => setState(() => item['isPurchased'] = !isPurchased),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: _cardDecoration(16),
        child: Row(
          children: [
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                color: isPurchased ? AppColors.primary : Colors.transparent,
                borderRadius: BorderRadius.circular(6),
                border: Border.all(
                  color: isPurchased
                      ? AppColors.primary
                      : AppColors.grey.withOpacity(0.5),
                  width: 1.5,
                ),
              ),
              child: isPurchased
                  ? const Icon(Icons.check, size: 16, color: Colors.white)
                  : null,
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText.TextSemiBold(
                    item['name'],
                    fontSize: 15.0,
                    color: isPurchased ? AppColors.grey : AppColors.primary,
                  ),
                  const SizedBox(height: 2),
                  CustomText.TextRegular(
                    isPurchased ? 'Purchased' : item['subtitle'],
                    fontSize: 12.0,
                    color: AppColors.grey,
                  ),
                ],
              ),
            ),
            _badge(item['qty'], 8),
          ],
        ),
      ),
    );
  }

  Widget _badge(String text, double radius) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: AppColors.primary.withOpacity(0.1),
        borderRadius: BorderRadius.circular(radius),
      ),
      child: CustomText.TextMedium(text,
          fontSize: 13.0, color: AppColors.primary),
    );
  }

  BoxDecoration _cardDecoration(double radius) {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(radius),
      border: Border.all(color: AppColors.border),
    );
  }
}