import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pulsefit_dashboard/Widget/LightTheme.dart';
import 'package:pulsefit_dashboard/Widget/DarkTheme.dart';

Widget GridCard (

BuildContext context,
String title,
IconData icon,
Color color,

){


  final width = MediaQuery.of(context).size.width;
  final height = MediaQuery.of(context).size.height;

  return Card(

    elevation: 8,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(15),
    ),

    child: Container(

      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        // color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          Icon(
            icon,
            size: width > 600 ? 80 : 40,
            color: color,
          ),

          SizedBox(height: height * 0.02),

          Text(
            title,
            style:GoogleFonts.poppins(
              fontSize: width > 600 ? 24 : 18,
              color: Colors.black

            )
          ),
        ],
      ),
    ),
  );
}