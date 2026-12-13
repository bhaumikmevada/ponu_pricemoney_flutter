import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:ponu_pricemoney/core/routes/app_routes.dart';
import 'package:ponu_pricemoney/core/theme/app_colors.dart';
import 'package:ponu_pricemoney/core/widgets/CustomText.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  void _redirectScreen(BuildContext context){
    Future.delayed(Duration(seconds: 3),(){

      context.go(AppRoutes.loginScreenRoute);

    });
  }

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_)async{
      _redirectScreen(context);
    });

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Center(
        child: Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child:  Center(
            child: CustomText.TextSemiBold('P',fontSize: 40.0,color: AppColors.primary),
          ),
        ),
      ),
    );
  }
}

