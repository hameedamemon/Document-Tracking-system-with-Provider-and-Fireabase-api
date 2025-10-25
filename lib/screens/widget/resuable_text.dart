import "package:document_tracking_system1/Core/constants/colors.dart";
import "package:flutter/cupertino.dart";
import "package:flutter/material.dart";

Widget ReusableText(
  String text, {
  Color? textColor,
  FontWeight? fontWeight,
  double? textSize,
  TextAlign? textAlign,
}) {
  return Center(
      child: Text(
    text,
    textAlign: textAlign,
    style:
        TextStyle(color: textColor, fontSize: textSize, fontWeight: fontWeight),
  ));
}

Widget leftSideText(
  BuildContext context, {
  required String text,
 double?  textSize,
 Color? textColor,
}) {
  double height = MediaQuery.of(context).size.height;
  double width = MediaQuery.of(context).size.width;

  return Padding(
    padding: EdgeInsets.symmetric(horizontal: width*0.05),
    child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          text,
          style: TextStyle(
              fontSize: textSize,
              fontWeight: FontWeight.bold,
              color:textColor),
        )),
  );
}
Widget tableText(BuildContext context,{String ? tableText,}){
  double width=MediaQuery.of(context).size.width;
  return 
   Text(tableText!,style: TextStyle(fontSize:width*0.04,color: red,fontWeight: FontWeight.w500 ),);

}