
import 'package:flutter/material.dart';

Widget elevatedButton(BuildContext context,{required String bottontext}){
  double width = MediaQuery.sizeOf(context).width;

  return SizedBox(
                              // width: width * 0.18,
                              child: ElevatedButton(
                                onPressed: () {},
                                style: ElevatedButton.styleFrom(
                                   shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.zero, // 🔹 makes corners rectangular
      ),
                                  backgroundColor: Colors.blue,
                                
                                ),
                                child:  Text(
                                  bottontext,
                                  style: TextStyle(color: Colors.white,fontSize: width*0.025,fontWeight: FontWeight.w500),
                                ),
                              ),
                            );
}