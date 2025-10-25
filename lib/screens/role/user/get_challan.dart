import "package:document_tracking_system1/screens/role/user/form_submision.dart";
import "package:document_tracking_system1/screens/role/user/user_home_page.dart";
import "package:document_tracking_system1/screens/widget/reusable_textfeild.dart";
import "package:flutter/material.dart";

import "../../../Core/constants/colors.dart";
import "../../widget/resuable_text.dart";
import "../../widget/reusable_container.dart";

class get_challan extends StatefulWidget {
  const get_challan({super.key});

  @override
  State<get_challan> createState() => _get_challanState();
}

class _get_challanState extends State<get_challan> {
  String? selectedValue;
  List<String> items = ['MarkSheet', 'Certificate', 'Pass certificate '];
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
                      color: index < 2 ? red : transparent,
                      shape: BoxShape.circle,
                      border: Border.all(color: white, width: 2),
                    ),
                  ),
                );
              }),
            ),
            SizedBox(height: height * 0.01),

            ReusableText(
              "Fill form for challan",
              textColor: white,
              fontWeight: FontWeight.bold,
                          textSize: height*0.035,

              textAlign: TextAlign.center,
            ),
            SizedBox(height: height * 0.01),
            reusableTextFeild(context, "Roll No", "feildtext"),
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
            dropdownButtonformfeild(
              context,
              items: items,
              selectedValue: selectedValue,
              labelText: "Challan for",
              hintTxt: "Select challan type",
              onchange: (value) {
                setState(() {
                  selectedValue = value;
                });
              },
            ),
            SizedBox(height: height * 0.02),
            reusableWithoutCircullarContainer(context, "Print"),
            SizedBox(height: height * 0.02),
            reusableContainer(context, "Next", onTapped: () {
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
        ));
  }
}
