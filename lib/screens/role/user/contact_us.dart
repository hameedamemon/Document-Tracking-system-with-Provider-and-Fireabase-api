import 'package:document_tracking_system1/screens/role/user/FAQ.dart';
import 'package:document_tracking_system1/screens/widget/reusable_container.dart';
import 'package:flutter/material.dart';

import '../../../Core/constants/colors.dart';
import '../../widget/resuable_text.dart';
import '../../widget/reusable_textfeild.dart';
import 'user_home_page.dart';

class contact_us extends StatefulWidget {
  const contact_us({super.key});

  @override
  State<contact_us> createState() => _contact_usState();
}

class _contact_usState extends State<contact_us> {
  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;

    double width = MediaQuery.of(context).size.width;

    return Scaffold(
       appBar: AppBar(
        backgroundColor: backGroundDarkBlue,
         leading: IconButton(
    icon: Icon(Icons.arrow_back, color: white),
    onPressed: () {
      Navigator.pop(context);
    },)
      ),
      backgroundColor: backGroundDarkBlue,
      body: SingleChildScrollView(
        child: Column( children: [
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
                  width: width * 0.07,
                  height: height * 0.05,
                  decoration: BoxDecoration(
                    color: index < 5 ? red : transparent,
                    shape: BoxShape.circle,
                    border: Border.all(color: white, width: 2),
                  ),
                ),
              );
            }),
          ),
          SizedBox(height: height * 0.02),
          ReusableText(
            "Fill in your query below",
            textColor: white,
            fontWeight: FontWeight.bold,
            textSize: height*0.035,
            textAlign: TextAlign.center,
          ),
          SizedBox(height: height * 0.02),
          ReusableText(
            "Checck FAQ page to see if your \nquestions are already answered",
            textColor: white,
            fontWeight: FontWeight.normal,
            textSize: height*0.022,
            textAlign: TextAlign.center,
          ),
          SizedBox(height: height * 0.02),
          reusableTextFeild(context, "Roll No", "Enter youe Roll No"),
              SizedBox(height: height * 0.01),
            reusableTextFeild(context, "Class", "XYZ"),
              SizedBox(height: height * 0.01),
              reusableTextFeild(context, "Department", "FET"),
              SizedBox(height: height * 0.05),
        textfeildOutlinedBorder(context,labelText: "Description",feildtext: "Write here..."),
              SizedBox(height: height * 0.02),

                reusableWithoutCircullarContainer(context, "Submit"),
              SizedBox(height: height * 0.02),
              reusableContainer(context, "Frequently asked questions", onTapped: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => FAQ(),
                    ));
              }, containerHeight: height * 0.05, containerWidth: width * 0.9),
              reusableContainer(context, "Main Menu",
                  onTapped: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => UserHomePage(),));
                  },
                  containerHeight: height * 0.05,
                  containerWidth: width * 0.9),
        
        ]),
      ),
    );
  }
}
