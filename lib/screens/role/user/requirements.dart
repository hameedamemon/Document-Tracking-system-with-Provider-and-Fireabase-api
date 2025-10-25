import 'package:flutter/material.dart';

import '../../../Core/constants/colors.dart';
import '../../widget/resuable_text.dart';
import '../../widget/reusable_container.dart';
import 'form_submision.dart';
import 'user_home_page.dart';

class requirements extends StatefulWidget {
  const requirements({super.key});

  @override
  State<requirements> createState() => _requirementsState();
}

class _requirementsState extends State<requirements> {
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
        child: Column(crossAxisAlignment: CrossAxisAlignment.center, children: [
          // SizedBox(height: height * 0.02),
          ReusableText(
            "Form Automation",
            textColor: white,
            fontWeight: FontWeight.bold,
            textSize: height * 0.035,
            textAlign: TextAlign.center,
          ),
          SizedBox(height: height * 0.01),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(7, (index) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: Container(
                  width: width * 0.07,
                  height: height * 0.05,
                  decoration: BoxDecoration(
                    color: index < 6 ? red : transparent,
                    shape: BoxShape.circle,
                    border: Border.all(color: white, width: 2),
                  ),
                ),
              );
            }),
          ),
          SizedBox(height: height * 0.01),

          ReusableText(
            "Requirements",
            textColor: white,
            fontWeight: FontWeight.bold,
            textSize: height * 0.035,
            textAlign: TextAlign.center,
          ),
          SizedBox(height: height * 0.02),
          leftSideText(context,
              text: "Pass Certificate",
              textSize: height * 0.035,
              textColor: white),
         

          leftSideText(context,
              text: "Clearance of Cl",
              textSize: height * 0.027,
              textColor: mediumWhite),
              leftSideText(context,
              text: "Clearance of Saminar Library",
              textSize: height * 0.027,
              textColor: mediumWhite),
              leftSideText(context,
              text: "Clearance of Hostels",
              textSize: height * 0.027,
              textColor: mediumWhite),
              leftSideText(context,
              text: "Mark sheets of all passing years",
              textSize: height * 0.027,
              textColor: mediumWhite),
 SizedBox(height: height * 0.03),
 leftSideText(context,
              text: "Transcript",
              textSize: height * 0.035,
              textColor: white),

               leftSideText(context,
              text: "Enrollment card or ID Card",
              textSize: height * 0.027,
              textColor: mediumWhite),
              leftSideText(context,
              text: "NIC",
              textSize: height * 0.027,
              textColor: mediumWhite),
              leftSideText(context,
              text: "Pass Certificate",
              textSize: height * 0.027,
              textColor: mediumWhite),

              SizedBox(height: height * 0.08),
            reusableContainer(context, "Form Submission", onTapped: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => form_submision(),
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
