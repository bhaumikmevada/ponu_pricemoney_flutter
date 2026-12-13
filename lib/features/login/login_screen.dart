import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:ponu_pricemoney/core/constants/app_strings.dart';
import 'package:ponu_pricemoney/core/routes/app_routes.dart';
import 'package:ponu_pricemoney/core/theme/app_colors.dart';
import 'package:ponu_pricemoney/core/widgets/CustomButton.dart';
import 'package:ponu_pricemoney/core/widgets/CustomText.dart';
import 'package:ponu_pricemoney/core/widgets/CustomTextFormField.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  final TextEditingController _phoneController = TextEditingController(text: '12345 67890');
  final FocusNode _phoneFocus = FocusNode();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              // Logo
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Center(
                  child: CustomText.TextSemiBold('P',fontSize: 40.0,color: AppColors.white),
                ),
              ),
              const SizedBox(height: 5),

              // App Name
              CustomText.TextSemiBold(AppStrings.appName,fontSize: 18.0),
              const SizedBox(height: 6),
              CustomText.TextRegular('Your personal shopping memory',),

              const SizedBox(height: 20),
              // Mobile Number Label
              Align(
                alignment: Alignment.centerLeft,
                child: CustomText.TextMedium(AppStrings.mobileNo,color: AppColors.text),
              ),
              const SizedBox(height: 5),

              // Phone Input
              Container(
                height: 56,

                child: Row(
                  children: [

                    Expanded(
                      child: CustomTextFormField(
                        controller: _phoneController,
                        focusNode: _phoneFocus,
                        hintText: AppStrings.mobileNo,
                        textInputType: TextInputType.phone,
                        textInputAction: TextInputAction.done,
                        isMobileNo: true,
                        isPrefixIcon: true,
                        isSuffixIcon: false,
                        contentPadding: EdgeInsets.zero,
                        prefixIcon: Icon(Icons.phone_android,color: AppColors.primary,),
                        onChange: (String p1) {  },
                        onTap: () {  },
                      ),
                    ),
                    const SizedBox(width: 12),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Get OTP Button
              SizedBox(
                width: double.infinity,
                height: 56,
                child: CustomButton(
                    text: AppStrings.login,
                    callback: (){
                      context.go(AppRoutes.bottomDrawerScreen);
                    }
                ),
              ),
              const SizedBox(height: 24),

            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _phoneController.dispose();
    _phoneFocus.dispose();
    super.dispose();
  }

}
