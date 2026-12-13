
import 'package:flutter/cupertino.dart';

import '../theme/app_colors.dart';

class CustomText{


  static String fontSatoshi = "Satoshi";

  static Widget TextRegular(String message,{fontSize = 14.0,color = AppColors.text,textAlign = TextAlign.left,
    TextDecoration decoration = TextDecoration.none,TextOverflow overflow = TextOverflow.clip,int maxLine = 1}){
    return Text(message,style: TextStyle(fontFamily: fontSatoshi,fontWeight: FontWeight.w400,fontSize: fontSize,color: color,
    decoration: decoration,decorationColor: AppColors.hint,decorationThickness: 0.5,overflow: overflow),textAlign: textAlign,maxLines: maxLine,);
  }

  static Widget TextMedium(String message,{fontSize = 14.0,color = AppColors.text,
    TextDecoration decoration = TextDecoration.none,TextAlign textAlign = TextAlign.start,
    TextOverflow overflow = TextOverflow.clip,int maxLine = 1}){
    return Text(message,style: TextStyle(fontFamily: fontSatoshi,fontWeight: FontWeight.w500,fontSize: fontSize,color: color,
        decoration: decoration,overflow: overflow),textAlign: textAlign,maxLines: maxLine,);
  }

  static Widget TextSemiBold(String message,{fontSize = 14.0,color = AppColors.text}){
    return Text(message,style: TextStyle(fontFamily: fontSatoshi,fontWeight: FontWeight.w600,fontSize: fontSize,color: color),);
  }

  static Widget TextBold(String message,{fontSize = 14.0,color = AppColors.text,TextDecoration decoration = TextDecoration.none,
  TextAlign textAlign = TextAlign.left}){
    return Text(message,style: TextStyle(fontFamily: fontSatoshi,fontWeight: FontWeight.w700,fontSize: fontSize,color: color,
    decoration: decoration),textAlign: textAlign,);
  }

  static Widget AppText(String message,{fontSize = 16.0,color = AppColors.text}){
    return Text(message,style: TextStyle(fontFamily: fontSatoshi,fontWeight: FontWeight.w700,fontSize: fontSize,color: color),);
  }

}