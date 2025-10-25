import 'package:flutter/material.dart';

import '../../widget/elevatedButton.dart';
import '../../widget/reusable_container.dart';
import '../../widget/reusable_textfeild.dart';
class register extends StatefulWidget {
  const register({super.key});

  @override
  State<register> createState() => _registerState();
}

class _registerState extends State<register> {
  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.sizeOf(context).height;
    double width = MediaQuery.sizeOf(context).width;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Container(
            height: height*0.4,
            margin: EdgeInsets.all(width*0.03,),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(5),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
            
        containerHeader(context,textheader: "Register"),
                Padding(
                  padding:  EdgeInsets.only(left:width*0.05,right: width*0.05,top:height*0.01),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                 leftTextandTextFeild(context, labelText:"Name"),
// 
                       SizedBox(height: height*0.01),
                 
                 leftTextandTextFeild(context, labelText:"Email Address"),
                       SizedBox(height: height*0.01),
                 
                 leftTextandTextFeild(context, labelText:"Password"),
         SizedBox(height: height*0.01),
                 
                 leftTextandTextFeild(context, labelText:"Confirm Password"),
      
         SizedBox(height: height*0.01),
        
                           Padding(
                             padding: EdgeInsets.only(left: width*0.28),
                             child: SizedBox(height:height*0.045,child:  elevatedButton(context,bottontext: "Register")),
                           ),
                           
                          
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
        )));
  }
}

