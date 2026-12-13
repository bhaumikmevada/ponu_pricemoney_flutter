import 'package:flutter/material.dart';
import 'package:ponu_pricemoney/core/constants/app_strings.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/CustomText.dart';

class ProductScreen extends StatefulWidget {
  const ProductScreen({super.key});

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  int _selectedCategory = 0;
  final List<String> _categories = ['All', 'Dairy', 'Oil', 'Staples'];

  final List<Map<String, dynamic>> _products = [
    {
      'name': 'Amul Milk 1 L',
      'subtitle': 'Lowest ₹64 · 6 records',
      'price': '₹68',
      'isUnverified': false,
      'isPersonal': false,
    },
    {
      'name': 'Fortune Oil 1 L',
      'subtitle': 'Lowest ₹158 · 4 records',
      'price': '₹165',
      'isUnverified': false,
      'isPersonal': false,
    },
    {
      'name': 'Aashirvaad Atta 5 kg',
      'subtitle': 'Lowest ₹255 · 3 records',
      'price': '₹265',
      'isUnverified': false,
      'isPersonal': false,
    },
    {
      'name': 'ABC Mango\nJuice 1 L',
      'subtitle': 'Personal product',
      'price': null,
      'isUnverified': true,
      'isPersonal': true,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      // Yahan bottomNavigationBar nahi lagana hai
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
              child: CustomText.TextSemiBold(
                AppStrings.products,
                fontSize: 26.0,
              ),
            ),
            const SizedBox(height: 16),

            // Search Bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Container(
                height: 48,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AppColors.border),
                ),
                child: TextField(
                  decoration: InputDecoration(
                    hintText: AppStrings.searchProducts,
                    hintStyle: TextStyle(
                      color: AppColors.grey,
                      fontSize: 15.0,
                    ),
                    prefixIcon: Icon(
                      Icons.search,
                      color: AppColors.grey,
                      size: 22,
                    ),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Category Chips
            SizedBox(
              height: 40,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: _categories.length,
                separatorBuilder: (_, __) => const SizedBox(width: 10),
                itemBuilder: (context, index) {
                  final isSelected = _selectedCategory == index;
                  return GestureDetector(
                    onTap: () {
                      setState(() => _selectedCategory = index);
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 18, vertical: 8),
                      decoration: BoxDecoration(
                        color: isSelected ? AppColors.primary : Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: isSelected
                              ? AppColors.primary
                              : AppColors.border,
                        ),
                      ),
                      child: Center(
                        child: CustomText.TextMedium(
                          _categories[index],
                          fontSize: 14.0,
                          color: isSelected ? Colors.white : AppColors.grey,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 16),

            // Products List
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 100),
                itemCount: _products.length,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  return _ProductCard(product: _products[index]);
                },
              ),
            ),
          ],
        ),
      ),

      // Floating Action Button
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // TODO: Add new product
        },
        backgroundColor: AppColors.primary,
        elevation: 4,
        child: const Icon(Icons.add, color: Colors.white, size: 28),
      ),
    );
  }
}

class _ProductCard extends StatelessWidget {
  final Map<String, dynamic> product;

  const _ProductCard({required this.product});

  @override
  Widget build(BuildContext context) {
    final bool isUnverified = product['isUnverified'] ?? false;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          // Icon
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              Icons.inventory_2_outlined,
              color: AppColors.primary,
              size: 22,
            ),
          ),
          const SizedBox(width: 12),

          // Name + Subtitle
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText.TextSemiBold(
                  product['name'],
                  fontSize: 15.0,
                ),
                const SizedBox(height: 3),
                CustomText.TextRegular(
                  product['subtitle'],
                  color: AppColors.grey,
                  fontSize: 12.0,
                ),
              ],
            ),
          ),

          // Price or Unverified Badge
          if (isUnverified)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF3E0),
                borderRadius: BorderRadius.circular(8),
              ),
              child: CustomText.TextMedium(
                'Unverified',
                fontSize: 12.0,
                color: const Color(0xFFE65100),
              ),
            )
          else
            CustomText.TextSemiBold(
              product['price'],
              fontSize: 16.0,
            ),
        ],
      ),
    );
  }
}