import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import 'CustomText.dart';

class CustomButton extends StatelessWidget {


  VoidCallback callback;
  String text;
  Color? backgroundColor;
  double radius;
  double fontSize;
  bool isIconShow;
  Widget? iconWidget;

  CustomButton({super.key,
    required this.text,
    required this.callback,
    this.backgroundColor = AppColors.primary,
    this.radius = 15,
    this.fontSize = 16.0,
    this.isIconShow = false,
    this.iconWidget
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: callback,
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radius),
        ),

      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          if(isIconShow && iconWidget != null)
            Container(
              margin: const EdgeInsets.only(right: 10),
              child: iconWidget,
            ),

          CustomText.TextSemiBold(text,fontSize: fontSize,color: Colors.white)

        ],
      ),
    );
  }
}
