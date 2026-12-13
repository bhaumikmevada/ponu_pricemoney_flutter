import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../theme/app_colors.dart';
import 'CustomText.dart';


class CustomTextFormField extends StatefulWidget {

  TextEditingController controller;
  double radius;
  String hintText;
  EdgeInsets contentPadding;
  Color fillColor;
  TextInputType textInputType;
  TextInputAction textInputAction;
  double fontSize;
  Function(String)? onChange;
  VoidCallback? onTap;
  Function(String)? onFieldSubmit;
  bool isPrefixIcon;
  bool isSuffixIcon;
  final prefixIcon;
  final suffixIcon;
  bool obscureText;
  bool isReadOnly;
  double suffixWidth;
  double suffixHeight;
  int? minLines;
  int? maxLines;
  bool isMobileNo;
  Color borderColor;
  bool isBorderVisible;
  FocusNode? focusNode;

  CustomTextFormField({
    super.key,
    required this.controller,
    this.radius = 10,
    required this.hintText,
    this.contentPadding = const EdgeInsets.all(17),
    this.fillColor = AppColors.white,
    required this.textInputType,
    required this.textInputAction,
    this.fontSize = 14.0,
    required this.onChange,
    required this.onTap,
    this.isPrefixIcon = true,
    this.isSuffixIcon = true,
    this.prefixIcon,
    this.suffixIcon,
    this.obscureText = false,
    this.isReadOnly = false,
    this.suffixWidth = 24,
    this.suffixHeight = 24,
    this.minLines = 1,
    this.maxLines = 1,
    this.isMobileNo = false,
    this.onFieldSubmit,
    this.borderColor = AppColors.border,
    this.isBorderVisible = true,
    this.focusNode,
  });

  @override
  State<CustomTextFormField> createState() => _CustomTextFormFieldState();
}

class _CustomTextFormFieldState extends State<CustomTextFormField> {
  late bool _isObscured;

  @override
  void initState() {
    super.initState();
    _isObscured = widget.obscureText;
  }


  @override
  Widget build(BuildContext context) {
  return TextFormField(
    focusNode: widget.focusNode,
    controller: widget.controller,
    readOnly: widget.isReadOnly,
    decoration: InputDecoration(
        filled: true,
        fillColor: widget.fillColor,
        border: InputBorder.none,

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(widget.radius),
          borderSide: widget.isBorderVisible ? BorderSide(
            color: widget.borderColor,
            width: 1.0,
          ) : BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(widget.radius),
          borderSide: widget.isBorderVisible ? BorderSide(color: AppColors.primary, width: 1.0) : BorderSide.none,
        ),
      hintText: widget.hintText,
      hintStyle: TextStyle(color: AppColors.hint,fontFamily: CustomText.fontSatoshi,fontSize: 14.0,fontWeight: FontWeight.w400,),
      contentPadding: widget.contentPadding,
      counterText: '',
      prefixIcon: widget.isPrefixIcon ? Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12.0),
        child: SizedBox(
          width: 28,
          height: 28,
          child: widget.prefixIcon,
        ),
      ) : null,
      suffixIcon: widget.isSuffixIcon ? Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18.0),
        child: SizedBox(
          width: widget.suffixWidth,
          height: widget.suffixHeight,
          child: widget.obscureText ? GestureDetector(
            onTap: () {
              setState(() {
                _isObscured = !_isObscured;
              });
            },
            child: Icon(
              _isObscured ? Icons.visibility_off : Icons.visibility,
              color: Colors.grey,
            ),
          ): widget.suffixIcon,
        ),
      ) : null
    ),
    keyboardType: widget.textInputType,
    textInputAction: widget.textInputAction,
    obscureText: _isObscured,
    maxLength: widget.isMobileNo ? 10 : null,
    style: TextStyle(
      fontSize: widget.fontSize,
      color: Colors.black,
      fontFamily: CustomText.fontSatoshi,
      fontWeight: FontWeight.w400
    ),
    onChanged: widget.onChange,
    onTap: widget.onTap,
    onFieldSubmitted: widget.onFieldSubmit,
    maxLines: widget.maxLines,
    minLines: widget.minLines,
  );
  }
}
