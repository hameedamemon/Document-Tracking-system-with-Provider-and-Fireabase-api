import 'package:document_tracking_system1/Core/constants/colors.dart';
import 'package:document_tracking_system1/screens/widget/elevatedButton.dart';
import 'package:document_tracking_system1/screens/widget/reusable_container.dart';
import 'package:document_tracking_system1/screens/widget/reusable_textfeild.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class login_page extends StatefulWidget {
  const login_page({super.key});

  @override
  State<login_page> createState() => _login_pageState();
}

class _login_pageState extends State<login_page> {
 
  bool rememberMe = false;

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.sizeOf(context).height;
    double width = MediaQuery.sizeOf(context).width;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Container(
            height: height*0.34,
            margin: EdgeInsets.all(width*0.03,),
            decoration: BoxDecoration(
              border: Border.all(color:greyShade),
              borderRadius: BorderRadius.circular(5),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
            
        containerHeader(context,textheader: "Login"),
                Padding(
                  padding:  EdgeInsets.only(left:width*0.05,right: width*0.05,top:height*0.01),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                 
                 leftTextandTextFeild(context, labelText:"Email Address"),
                       SizedBox(height: height*0.01),
                 
                 leftTextandTextFeild(context, labelText:"Password"),
        
        
                Padding(
                  padding: EdgeInsets.only(left: width*0.24),
                  child: Row(
                   
                    
                          children: [
                            
                            Checkbox(
                             
                              value: rememberMe,
                              onChanged: (value) {
                                setState(() {
                                  rememberMe = value!;
                                });
                              },
                            ),
                            Text("Remember Me"),
                          ],
                        ),
                ),
                 
                    
                      Padding(
                                        padding: EdgeInsets.only(left: width*0.27),

                        child: Row(
                          children: [
                           elevatedButton(context,bottontext: "Login"),
                            //  SizedBox(width: width*0.01),
                            TextButton(
                              onPressed: () {},
                              child:  Text(
                                "Forgot Your Password?",
                                style: TextStyle(
                                  color: Colors.blue,
                                  fontSize:height*0.018,
                                  fontWeight: FontWeight.bold
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
