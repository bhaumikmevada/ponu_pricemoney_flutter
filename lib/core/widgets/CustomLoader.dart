
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:ponu_pricemoney/core/theme/app_colors.dart';
import 'CustomText.dart';

class CustomLoader{

  static void showLoadingDialog(BuildContext context,bool isShowDialog){

    if(isShowDialog){

      showDialog(
          context: context,
          barrierDismissible: true,
          builder: (context){
            return Container(
              alignment: Alignment.center,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [

                  Container(
                    width: 130,
                    height: 130,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        color: AppColors.white
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [

                        const CircularProgressIndicator(color: AppColors.primary,),

                        const SizedBox(height: 10,),

                        CustomText.TextMedium("Loading"),

                      ],
                    ),
                  )

                ],
              ),
            );
          }
      );

    }else{
      Navigator.of(context).pop();
    }
    
  }
}