import 'package:document_tracking_system1/screens/role/user/contact_us.dart';
import 'package:flutter/material.dart';

import '../../../Core/constants/colors.dart';
import '../../widget/resuable_text.dart';
import '../../widget/reusable_container.dart';
import '../../widget/reusable_textfeild.dart';
import 'user_home_page.dart';

class documents_tracking extends StatefulWidget {
  const documents_tracking({super.key});

  @override
  State<documents_tracking> createState() => _documents_trackingState();
}

class _documents_trackingState extends State<documents_tracking> {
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
        child: Column(
           
            children: [
              ReusableText(
                "Form Automation",
                textColor: white,
                fontWeight: FontWeight.bold,
                           textSize: height*0.035,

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
                        color: index < 4 ? red : transparent,
                        shape: BoxShape.circle,
                        border: Border.all(color: white, width: 2),
                      ),
                    ),
                  );
                }),
              ),
              SizedBox(height: height * 0.02),

              ReusableText(
                "Document Tracking",
                textColor: white,
                fontWeight: FontWeight.bold,
                textSize: height*0.035,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: height * 0.04),
              reusableTextFeild(context, "Tracking ID", "Enter your Tracking ID here"),
              SizedBox(height: height * 0.08),
                 reusableWithoutCircullarContainer(context, "Track"),
          SizedBox(height: height * 0.05),
          reusableContainer(context, "Contact Us", onTapped: () {
            Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => contact_us(),
                ));
          }, containerHeight: height * 0.05, containerWidth: width * 0.9),
          SizedBox(height: height * 0.01),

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
