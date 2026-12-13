import 'package:flutter/material.dart';
import 'package:ponu_pricemoney/core/constants/app_strings.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/CustomText.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText.TextSemiBold('Good morning, User', fontSize: 24.0),
              const SizedBox(height: 4),
              CustomText.TextRegular('What did you spot today?',
                  color: AppColors.grey),
              const SizedBox(height: 24),
              _buildScanButton(),
              const SizedBox(height: 16),

              // Scan Receipt + Add Price
              Row(
                children: [
                  Expanded(
                    child: _ActionCard(
                      icon: Icons.receipt_long_rounded,
                      title: AppStrings.scanReceipt,
                      onTap: () {},
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _ActionCard(
                      icon: Icons.local_offer_outlined,
                      title: AppStrings.addPrice,
                      onTap: () {},
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 28),

              // Recent products header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CustomText.TextSemiBold(AppStrings.recentProducts,
                      fontSize: 17.0),
                  GestureDetector(
                    onTap: () {},
                    child: CustomText.TextMedium(
                      AppStrings.seeAll,
                      color: AppColors.primary,
                      fontSize: 14.0,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              const _ProductTile(
                name: 'Amul Milk 1L',
                store: 'Reliance Smart · 2 days ago',
                price: '₹68',
              ),
              const SizedBox(height: 10),
              const _ProductTile(
                name: 'Fortune Oil 1L',
                store: 'Kirana Corner · 5 days ago',
                price: '₹165',
              ),
              const SizedBox(height: 16),
              _buildShoppingListCard(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildScanButton() {
    return GestureDetector(
      onTap: () {
        // TODO: Navigate to scan product
      },
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
        decoration: BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.qr_code_scanner_rounded,
                  color: Colors.white, size: 24),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText.TextSemiBold(AppStrings.scanProduct,
                      color: Colors.white, fontSize: 17.0),
                  const SizedBox(height: 2),
                  CustomText.TextRegular(AppStrings.scanPrice,
                      color: Colors.white70, fontSize: 13.0),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildShoppingListCard() {
    return GestureDetector(
      onTap: () {},
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(Icons.format_list_bulleted_rounded,
                  color: AppColors.primary, size: 22),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText.TextSemiBold(AppStrings.shoppingList,
                      fontSize: 15.0),
                  const SizedBox(height: 2),
                  CustomText.TextRegular('4 items pending',
                      color: AppColors.grey, fontSize: 13.0),
                ],
              ),
            ),
            Icon(Icons.chevron_right_rounded, color: AppColors.grey),
          ],
        ),
      ),
    );
  }
}

class _ActionCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  const _ActionCard({
    required this.icon,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: const Color(0xFFF3F0FF),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: AppColors.primary, size: 24),
            ),
            const SizedBox(height: 10),
            CustomText.TextRegular(title),
          ],
        ),
      ),
    );
  }
}

class _ProductTile extends StatelessWidget {
  final String name;
  final String store;
  final String price;

  const _ProductTile({
    required this.name,
    required this.store,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: const Color(0xFFF3F0FF),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(Icons.inventory_2_outlined,
                color: AppColors.primary, size: 22),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText.TextRegular(name),
                const SizedBox(height: 2),
                CustomText.TextRegular(store, fontSize: 12.0),
              ],
            ),
          ),
          CustomText.TextRegular(price, fontSize: 16.0),
        ],
      ),
    );
  }
}