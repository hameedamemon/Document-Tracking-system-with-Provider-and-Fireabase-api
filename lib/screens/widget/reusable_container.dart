import "package:document_tracking_system1/Core/constants/colors.dart";
import "package:flutter/material.dart";

import "resuable_text.dart";

Widget reusableContainer(BuildContext context,
  String containerText, {
  double? containerHeight,
  double? containerWidth,
  VoidCallback? onTapped,
}) {
  double height = MediaQuery.of(context).size.height;
  double width = MediaQuery.of(context).size.width;
  return Center(
    child: Padding(
      padding: EdgeInsets.only(bottom: height * 0.02),
      child: GestureDetector(
        onTap: onTapped,
        child: Container(
            height: containerHeight ?? height * 0.08,
          width: containerWidth ?? width * 0.55, 
            decoration: BoxDecoration(
              color: white,
              borderRadius: BorderRadius.circular(30),
            ),
            child: ReusableText(containerText,
                textColor: red,
                fontWeight: FontWeight.bold,
                textSize: 16,
                textAlign: TextAlign.center)),
      ),
    ),
  );
}
   
Widget reusableWithoutCircullarContainer(BuildContext context,
  String containerText, {
  double? containerHeight,
  double? containerWidth,
  VoidCallback? onTapped,
}) {
  double height = MediaQuery.of(context).size.height;
  double width = MediaQuery.of(context).size.width;
  return Center(
    child: Padding(
      padding: EdgeInsets.only(bottom: height * 0.02),
      child: GestureDetector(
        onTap: onTapped,
        child: Container(
            height: containerHeight ?? height * 0.04,
          width: containerWidth ?? width * 0.9, 
            decoration: BoxDecoration(
              color: red,
       
            ),
            child: ReusableText(containerText,
                textColor: white,
                fontWeight: FontWeight.bold,
                textSize: 16,
                textAlign: TextAlign.center)),
      ),
    ),
  );
}   
Widget leftsideTextinContainer(BuildContext context,{EdgeInsets?margin, required String text,double? containerWidth,Color? containerColor,Color? textColor}){
double height=MediaQuery.of(context).size.height;
double width=MediaQuery.of(context).size.width;

  return   Container(
   height: height*0.045,
   width:containerWidth,
      margin: margin,
      decoration: BoxDecoration(
        color:containerColor,
    
      ),
      child: Center(child: Text(text, style: TextStyle(color:textColor,fontSize: height*0.02,fontWeight: FontWeight.bold))),
    );
}
Widget containerHeader (BuildContext context,{String ?textheader}){
double height=MediaQuery.of(context).size.height;
double width=MediaQuery.of(context).size.width;
  return 
                Container(
                  
                  width: double.infinity,
                  padding:  EdgeInsets.symmetric(
                    horizontal: width*0.01 ,  vertical: height*0.01),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    border: Border(
                      bottom: BorderSide(color:greyShade),
                    ),
                  ),
                  child:  Text(
                    textheader!,
                    style: TextStyle(
                        fontWeight: FontWeight.bold, color:lightBlack),
                  ),
                );
}