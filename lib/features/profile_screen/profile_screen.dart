import 'package:flutter/material.dart';
import 'package:ponu_pricemoney/core/constants/app_strings.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/CustomText.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 30),
        child: Column(
          children: [
            // Profile Header
            Row(
              children: [
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.15),
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: CustomText.TextSemiBold(
                      'J',
                      fontSize: 20.0,
                      color: AppColors.primary,
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText.TextSemiBold(
                      'Jack',
                      fontSize: 18.0,
                    ),
                    const SizedBox(height: 2),
                    CustomText.TextRegular(
                      'jack@email.com',
                      fontSize: 14.0,
                      color: AppColors.grey,
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 28),

            // Menu Card
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.border),
              ),
              child: Column(
                children: [
                  _profileTile(
                    icon: Icons.storefront_outlined,
                    title: AppStrings.myStore,
                    subtitle: '',
                    onTap: () {},
                  ),
                  _divider(),
                  _profileTile(
                    icon: Icons.shield_outlined,
                    title: AppStrings.privacy,
                    subtitle: AppStrings.locationOff,
                    onTap: () {},
                  ),
                  _divider(),
                  _profileTile(
                    icon: Icons.cloud_outlined,
                    title: AppStrings.backupSync,
                    subtitle: AppStrings.syncJustNow,
                    onTap: () {},
                  ),
                  _divider(),
                  _profileTile(
                    icon: Icons.download_outlined,
                    title: AppStrings.exportMyData,
                    subtitle: '',
                    onTap: () {},
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Delete Account
            GestureDetector(
              onTap: () {
                // TODO: Delete account confirmation
              },
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.border),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.delete_outline, color: Colors.red.shade400, size: 22),
                    const SizedBox(width: 10),
                    CustomText.TextMedium(
                      AppStrings.deleteAccount,
                      fontSize: 15.0,
                      color: Colors.red.shade400,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _divider() {
    return Divider(
      height: 1,
      thickness: 1,
      color: AppColors.border,
      indent: 16,
      endIndent: 16,
    );
  }

  _profileTile({required IconData icon, required String title, required String subtitle,
    required Null Function() onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: AppColors.primary, size: 22),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText.TextSemiBold(
                    title,
                    fontSize: 15.0,
                  ),
                  if (subtitle != null) ...[
                    const SizedBox(height: 2),
                    CustomText.TextRegular(
                      subtitle,
                      fontSize: 12.0,
                      color: AppColors.grey,
                    ),
                  ],
                ],
              ),
            ),
            Icon(
              Icons.chevron_right_rounded,
              color: AppColors.grey,
              size: 22,
            ),
          ],
        ),
      ),
    );
  }
}
