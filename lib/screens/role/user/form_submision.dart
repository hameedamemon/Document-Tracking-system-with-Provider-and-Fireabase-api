import 'package:document_tracking_system1/screens/role/user/documents_tracking.dart';
import 'package:document_tracking_system1/screens/role/user/requirements.dart';
import 'package:flutter/material.dart';

import '../../../Core/constants/colors.dart';
import '../../widget/resuable_text.dart';
import '../../widget/reusable_container.dart';
import '../../widget/reusable_textfeild.dart';
import 'user_home_page.dart';

class form_submision extends StatefulWidget {
  const form_submision({super.key});

  @override
  State<form_submision> createState() => _form_submisionState();
}

class _form_submisionState extends State<form_submision> {
  String? selectedValue; // ✅ move it here
  final List<String> document = [
    'MarkSheet',
    'Certificate',
    'Pass certificate'
  ];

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
        child: Column(children: [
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
                    color: index < 3 ? red : transparent,
                    shape: BoxShape.circle,
                    border: Border.all(color: white, width: 2),
                  ),
                ),
              );
            }),
          ),
          ReusableText(
            "Form submission for documents",
            textColor: white,
            fontWeight: FontWeight.bold,
            textSize: height * 0.03,
            textAlign: TextAlign.center,
          ),
          SizedBox(height: height * 0.01),
          reusableTextFeild(context, "Roll No", "Enter your Roll No"),
          SizedBox(height: height * 0.01),
          Row(
            children: [
              Expanded(
                child: reusableTextFeild(
                  context,
                  "First Name",
                  "XYZ",
                  padding:
                      EdgeInsets.only(left: width * 0.05, right: width * 0.05),
                ),
              ),
              Expanded(
                child: reusableTextFeild(
                  context,
                  "Last Name",
                  "XYZ",
                  padding:
                      EdgeInsets.only(left: width * 0.02, right: width * 0.05),
                ),
              ),
            ],
          ),
          SizedBox(height: height * 0.01),
          reusableTextFeild(context, "Class", "XYZ"),
          SizedBox(height: height * 0.01),
          reusableTextFeild(context, "Department", "XYZ"),
          SizedBox(height: height * 0.01),
          dropdownButtonformfeild(
            context,
            items: document,
            selectedValue: selectedValue,
            labelText: "Documents",
            hintTxt: "Choose documents",
            onchange: (value) {
              setState(() {
                selectedValue = value;
              });
            },
          ),
          SizedBox(height: height * 0.02),
          reusableTextFeild(
              context, "Phone Number", "Please provider your phone number "),
          SizedBox(height: height * 0.02),
          leftSideText(context,
              text: "Challan & Documents:",
              textSize: height * 0.025,
              textColor: white),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              leftsideTextinContainer(
                context,
                text: "Choose file",
                textColor: Colors.black,
                containerWidth: width * 0.2,
                containerColor: white,
                margin: EdgeInsets.only(
                  left: width * 0.05,
                ),
              ),
              leftsideTextinContainer(
                context,
                text: "No file Chooses",
                textColor: red,
                containerWidth: width * 0.27,
                containerColor: transparent,
                margin: EdgeInsets.only(
                  left: width * 0.02,
                ),
              ),
            ],
          ),
          SizedBox(height: height * 0.01),
          leftSideText(context,
              text:
                  "Note:check requirments page to see your documents should be uploaded",
              textSize: height * 0.02,
              textColor: white),
          SizedBox(height: height * 0.02),
          reusableWithoutCircullarContainer(context, "Submit"),
          SizedBox(height: height * 0.02),
          reusableContainer(context, "Next", onTapped: () {
            Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => documents_tracking(),
                ));
          }, containerHeight: height * 0.05, containerWidth: width * 0.9),
          reusableContainer(context, "Requirments ", onTapped: () {
            Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => requirements(),
                ));
          }, containerHeight: height * 0.05, containerWidth: width * 0.9),
          reusableContainer(context, "Main Menu", onTapped: () {
            Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => UserHomePage(),
                ));
          }, containerHeight: height * 0.05, containerWidth: width * 0.9),
        ]),
      ),
    );
  }
}
