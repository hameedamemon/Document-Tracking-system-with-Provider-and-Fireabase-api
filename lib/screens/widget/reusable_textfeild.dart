import 'package:document_tracking_system1/Core/constants/colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

Widget reusableTextFeild( BuildContext context,String labelText,String feildtext,{  EdgeInsetsGeometry? padding,
}){
  double height = MediaQuery.of(context).size.height;
  double width = MediaQuery.of(context).size.width;
  return Padding(
    padding: padding?? EdgeInsets.only(left:width*0.05,right:width*0.05,),
    child: TextField(
    // style: TextStyle(color:white),
    decoration: InputDecoration(
      hintText: feildtext,
      hintStyle: TextStyle(color: red,fontWeight: FontWeight.bold,fontSize: height*0.02,) ,

              floatingLabelBehavior: FloatingLabelBehavior.always, 
      labelText: labelText,
      labelStyle: TextStyle(color:white,fontWeight: FontWeight.bold,fontSize: 24),
      contentPadding: EdgeInsets.symmetric(vertical:height*0.01),
      enabledBorder: UnderlineInputBorder(
        borderSide: BorderSide(color:red, ),
      ),
      focusedBorder: UnderlineInputBorder(
        borderSide: BorderSide(color:red, ),
      ),
    ),
    ),
  );

}
Widget textfeildOutlinedBorder(
  BuildContext context, {
  required String labelText,
 required String feildtext,
  EdgeInsetsGeometry? padding,
}) {
  double height = MediaQuery.of(context).size.height;
  double width = MediaQuery.of(context).size.width;

  return Padding(
    padding: padding ?? EdgeInsets.only(left: width * 0.05, right: width * 0.05),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
      
        Text(
          labelText ,
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: height * 0.03,
          ),
        ),
        SizedBox(height: height * 0.01),

        
        TextField(
          maxLines: 4, 
          decoration: InputDecoration(
            hintText: feildtext,
            hintStyle: TextStyle(
              color: Colors.red,
              fontWeight: FontWeight.bold,
              fontSize: height * 0.025,
            ),
            contentPadding: EdgeInsets.symmetric(
              vertical: height * 0.03,
              horizontal: width * 0.03,
            ),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.white),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.white),
            ),
          ),
        ),
      ],
    ),
  );
}

Widget dropdownButtonformfeild(BuildContext context,{String ?labelText,required String hintTxt,Function(String?) ?onchange,  required List<String> items,
  required String? selectedValue,}  ){
  double height = MediaQuery.of(context).size.height;
  double width = MediaQuery.of(context).size.width;


  return   Padding(
    padding: EdgeInsets.only(left:width*0.05,right:width*0.05,),
    child: 
        DropdownButtonFormField(
          dropdownColor: white,
          
          decoration: InputDecoration(labelText:labelText,
          labelStyle: TextStyle(color: white,fontSize: height*0.03,fontWeight: FontWeight.bold)),
          hint:Padding(
            padding: EdgeInsets.only(top:height*0.012),
            child: Text(hintTxt,style: TextStyle(color: white,fontSize: height*0.02),),
          ),
          
          icon: Icon(Icons.keyboard_arrow_down_rounded,size: width*0.1,color: Colors.white,),
          value: selectedValue, style: TextStyle(color:red,fontSize: height*0.03),

          items:items.map((e) => DropdownMenuItem(
    value:e,
    
    child: Text(e,))).toList(),
     onChanged:onchange, ),
        
    
           );
}



Widget  leftTextandTextFeild(
  BuildContext context, {
  required String labelText,
}) {
  double height = MediaQuery.sizeOf(context).height;
  double width = MediaQuery.sizeOf(context).width;

  return Row(
    crossAxisAlignment: CrossAxisAlignment.center,
    children: [
      
      Expanded(
        child: Text(
          labelText,
          style: TextStyle(fontSize: width * 0.035),
        ),
      ),

      Expanded(
        flex: 2,
        child: SizedBox(
          height: height * 0.06,
          child: TextField(
            style: TextStyle(fontSize: width * 0.032), 
            decoration: InputDecoration(
              contentPadding: EdgeInsets.symmetric(
                horizontal: width * 0.02,
                vertical: height * 0.015,
              ),
              isDense: true,
              border: OutlineInputBorder(
                borderSide: BorderSide(color: greyShade),
              ),
            ),
          ),
        ),
      ),
    ],
  );
}
