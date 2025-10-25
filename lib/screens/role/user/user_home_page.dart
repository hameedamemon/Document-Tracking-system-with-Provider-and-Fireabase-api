// ignore_for_file: use_key_in_widget_constructors, unused_local_variable

import 'package:document_tracking_system1/Core/constants/colors.dart';
import 'package:document_tracking_system1/screens/role/user/FAQ.dart';
import 'package:document_tracking_system1/screens/role/user/contact_us.dart';
import 'package:document_tracking_system1/screens/role/user/documents_tracking.dart';
import 'package:document_tracking_system1/screens/role/user/form_submision.dart';
import 'package:document_tracking_system1/screens/role/user/get_challan.dart';
import 'package:document_tracking_system1/screens/role/user/requirements.dart';
import 'package:document_tracking_system1/screens/widget/resuable_text.dart';
import 'package:flutter/material.dart';

import '../../widget/reusable_container.dart';

class UserHomePage extends StatefulWidget {
  @override
  State<UserHomePage> createState() => _UserHomePageState();
}

class _UserHomePageState extends State<UserHomePage> {
 

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: backGroundDarkBlue,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: height * 0.05),
            ReusableText(
              "Form Automation",
              textColor: white,
              fontWeight: FontWeight.bold,
              textSize: height*0.035,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: height * 0.02),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(7, (index) {
              
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: Container(
                   width: width*0.07,
                    height: height*0.05,
                    decoration: BoxDecoration(
                      color:index<1?red:transparent,
                      shape: BoxShape.circle,
                      border: Border.all(color: white, width: 2),
                    ),
                  ),
                );
              }),
            ),
            SizedBox(height: height * 0.03),
            ReusableText(
              "What Service would you like to avail",
              textColor: white,
              fontWeight: FontWeight.bold,
                          textSize: height*0.03,
        
              textAlign: TextAlign.center,
            ),
            SizedBox(height: height * 0.02),
            ReusableText(
              "Choose one of the Services below\naccording to your need!",
              textColor: white,
              fontWeight: FontWeight.normal,
              textSize: height*0.02,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: height * 0.02),
            reusableContainer(context,"Get Challan", onTapped:  () {
        Navigator.push(context,MaterialPageRoute(builder: (context) => get_challan(),));}),
        
           
          
            
            reusableContainer(
          context,
          "Form Submission",
          onTapped: () {
        Navigator.push(context,MaterialPageRoute(builder: (context) => form_submision(),));
        
          },
        ),
        
        reusableContainer(
          context,
          "Documents Tracking",
          onTapped: () {
            Navigator.push(context, MaterialPageRoute(builder: (context) => documents_tracking(),));
          },
        ),
        
        reusableContainer(
          context,
          "Contact Us",
          onTapped: () {
            Navigator.push(context, MaterialPageRoute(builder: (context) => contact_us(),));
        
          },
        ),
        
        reusableContainer(
          context,
          "Requirements",
          onTapped: () {
            Navigator.push(context, MaterialPageRoute(builder: (context) => requirements(),));
          },
        ),
        
        reusableContainer(
          context,
          "FAQ",
        onTapped:  () {
            Navigator.push(context, MaterialPageRoute(builder: (context) => FAQ(),));
          },
          
        ),
        
          ],
        ),
      ),
    );
  }
}
