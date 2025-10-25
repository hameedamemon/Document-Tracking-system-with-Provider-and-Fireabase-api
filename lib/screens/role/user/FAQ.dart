import 'package:flutter/material.dart';

import '../../../Core/constants/colors.dart';
import '../../widget/resuable_text.dart';
import '../../widget/reusable_container.dart';
import 'user_home_page.dart';

class FAQ extends StatefulWidget {
  const FAQ({super.key});

  @override
  State<FAQ> createState() => _FAQState();
}

class _FAQState extends State<FAQ> {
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
                    color: index < 7 ? red : transparent,
                    shape: BoxShape.circle,
                    border: Border.all(color: white, width: 2),
                  ),
                ),
              );
            }),
          ),
          SizedBox(height: height * 0.01),

          ReusableText(
            "Frequently asked questions",
            textColor: white,
            fontWeight: FontWeight.bold,
            textSize: height * 0.035,
            textAlign: TextAlign.center,
          ),
          SizedBox(height: height * 0.05),

           leftSideText(context,
              text: "How long does Degree take?",
              textSize: height * 0.027,
              textColor: mediumWhite),
          SizedBox(height: height * 0.02),

                leftSideText(context,
              text: "How long does Degree take?",
              textSize: height * 0.027,
              textColor: mediumWhite),
          SizedBox(height: height * 0.02),

                leftSideText(context,
              text: "How long does Degree take?",
              textSize: height * 0.027,
              textColor: mediumWhite),
              
  SizedBox(height: height * 0.02),

                leftSideText(context,
              text: "How long does Degree take?",
              textSize: height * 0.027,
              textColor: mediumWhite),
  SizedBox(height: height * 0.15),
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
