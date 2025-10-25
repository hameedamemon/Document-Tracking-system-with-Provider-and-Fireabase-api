import 'package:document_tracking_system1/Core/constants/colors.dart';
import 'package:document_tracking_system1/screens/widget/resuable_text.dart';
import 'package:flutter/material.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body:
          // Row(
          //   children: [
          //     // ---------- LEFT SIDEBAR ----------
          //     Container(
          //       width: width * 0.18,
          //       height: height,
          //       color: const Color(0xFF1E1E2C),
          //       child: Column(
          //         crossAxisAlignment: CrossAxisAlignment.start,
          //         children: [
          //           const SizedBox(height: 40),
          //           Padding(
          //             padding: const EdgeInsets.only(left: 20),
          //             child: Text(
          //               "Dashboard",
          //               style: TextStyle(
          //                 color: Colors.white,
          //                 fontSize: width * 0.015,
          //                 fontWeight: FontWeight.bold,
          //               ),
          //             ),
          //           ),
          //           const SizedBox(height: 40),
          //           sidebarItem(Icons.request_page, "Requests"),
          //           sidebarItem(Icons.message, "Messages"),
          //           sidebarItem(Icons.logout, "Logout"),
          //         ],
          //       ),
          //     ),

          // ---------- MAIN CONTENT ----------
          SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: SizedBox(
              width: 1500,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ---------- HEADER ----------
                  Row(
                    // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Request Details",
                        style: TextStyle(
                          fontSize: width * 0.04,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      SizedBox(
                        width: width * 0.25,
                        child: TextField(
                          decoration: InputDecoration(
                            hintText: "Search...",
                            prefixIcon: const Icon(Icons.search),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(6),
                              borderSide: BorderSide(
                                  color: Colors.grey.shade300, width: 1),
                            ),
                            contentPadding: const EdgeInsets.symmetric(
                                vertical: 0, horizontal: 10),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // ---------- TABLE HEADER ----------
                  Container(
                    // padding: const EdgeInsets.symmetric(vertical: 10),
                    // color: Colors.grey.shade200,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        tableText(context, tableText: "Name"),
                        //  SizedBox(width: width * 0.07),
                        tableText(context, tableText: "Roll No "),
                        //  SizedBox(width: width * 0.07),

                        tableText(context, tableText: "Department"),
                        //  SizedBox(width: width * 0.07),

                        tableText(context, tableText: "Document Type"),
                        tableText(context, tableText: "Submission Date"),
                        tableText(context, tableText: "Tracking ID"),
                        tableText(context, tableText: "Phone "),
                        tableText(context, tableText: "Challan and Documents"),
                      ],
                    ),
                  ),

                  // Divider(
                  //   color:darkBlack,
                  //   thickness: height*0.0005,
                  // ),

                  Expanded(
                    child: ListView.builder(
                      itemCount: 5,
                      itemBuilder: (context, index) {
                        final bool isEven = index % 2 == 0;
                        return Container(
                          height: height * 0.09,
                          decoration: BoxDecoration(
                            color: isEven ? greyShade : white,
                            border: Border(
                              bottom: BorderSide(
                                  color: Colors.black, width: width * 0.0009),
                              top: BorderSide(
                                  color: Colors.black, width: width * 0.0009),
                            ),
                          ),
                          child: Row(
                            children: [
                              tableText(context, tableText: "Ali"),
                              tableText(context, tableText: "2K19/SWE/99"),
                              tableText(context, tableText: "Software Engneering"),
                              tableText(context, tableText: "Mark Sheet"),
                              tableText(context, tableText: "2023-12-23 "),
                              tableText(context, tableText: "Name"),

                              // Expanded(
                              //   flex: 3,
                              //   child: Row(
                              //     mainAxisAlignment: MainAxisAlignment.center,
                              //     children: [
                              //       actionButton("Download", Colors.orange),
                              //       const SizedBox(width: 8),
                              //       actionButton("Accept", Colors.green),
                              //       const SizedBox(width: 8),
                              //       actionButton("Reject", Colors.red),
                              //       const SizedBox(width: 8),
                              //       actionButton("Upload", Colors.blue),
                              //     ],
                              //   ),
                              // ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

//   // ---------- Action Button ----------
//   Widget actionButton(String text, Color color) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
//       decoration: BoxDecoration(
//         color: color,
//         borderRadius: BorderRadius.circular(4),
//       ),
//       child: Text(
//         text,
//         style: const TextStyle(color: Colors.white, fontSize: 11),
//       ),
//     );
//   }
// }
