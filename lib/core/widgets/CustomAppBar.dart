import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:ponu_pricemoney/core/theme/app_colors.dart';
import 'CustomText.dart';


class CustomAppBar extends StatelessWidget implements PreferredSize{

  String title;
  AppBar appBar;
  bool isBackIcon;
  bool isProfileIcon;

  CustomAppBar({
    super.key,
    required this.appBar,
    required this.title,
    this.isBackIcon = true,
    this.isProfileIcon = false
  });

  @override
  Widget build(BuildContext context) {

    return AppBar(
      backgroundColor: AppColors.white,
      elevation: 0,
      automaticallyImplyLeading: false,
      surfaceTintColor: AppColors.white,
      titleSpacing: 0.0,
      title: CustomText.TextBold(
        title,
        fontSize: 16.0,
        color: AppColors.primary,
      ),
    );
  }


  @override
  Widget get child => throw UnimplementedError();

  @override
  Size get preferredSize => Size.fromHeight(appBar.preferredSize.height);
}
