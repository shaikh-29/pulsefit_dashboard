import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

final ThemeData DarkTheme=ThemeData(


  useMaterial3: true,

//   dark mode
brightness: Brightness.dark,


//     main app color

colorScheme: ColorScheme.dark(

    primary: Colors.lightBlue.shade400,
    secondary:  Colors.orangeAccent,

),


//   screen color

scaffoldBackgroundColor: Colors.black,


//   card colors

cardColor: Colors.grey.shade300,


//   text colors

textTheme: TextTheme(
  bodyLarge: GoogleFonts.poppins(
    fontSize: 18,
    color: Colors.black
  ),


  bodyMedium: GoogleFonts.poppins(
    fontSize: 15,
    color: Colors.white
  )
)





);