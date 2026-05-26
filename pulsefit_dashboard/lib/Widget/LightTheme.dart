  import 'package:flutter/material.dart';
 import 'package:google_fonts/google_fonts.dart';


  final ThemeData LightTheme = ThemeData(

      useMaterial3: true,



  //    light mode

      brightness: Brightness.light,

  //   main app color

  colorScheme: ColorScheme.light(
    primary: Colors.lightBlue.shade400,
    secondary: Colors.orangeAccent,

  ),

  //   screen background color

  scaffoldBackgroundColor: Colors.white,

  //   card color

  cardColor: Colors.white60,

  //   app text styles

  textTheme: TextTheme(



    bodyLarge: GoogleFonts.poppins(
      fontSize: 18,
      color: Colors.black
    ),


    bodyMedium: GoogleFonts.poppins(

      fontSize: 15,
      color: Colors.black,

    )


  )


  );