import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ColorsApp {
  static const blueStrong = Color(0xFF04165D);
  static const blue = Color(0xFF009EF7);
  static const info = blue;
  static const cyanStrong = Color(0xFF29C4F8);
  static const cyan = Color(0xFF4AF3F8);
  static const grey = Color(0xff212738);
  static const lightGrey = Color(0xfff5f5f5);
  static const veryLigGray = Color(0xfff3f3f3);
  static const white = Color(0xffffffff);
  static const black = Color(0xff000000);
  static const danger = Color(0xFFF1416C);
  static const red = Color(0xFFFF000C);
  static const warning = Color.fromARGB(255, 255, 177, 59);
  static const hintText = Color(0xff9e9e9e);
  static const background = Color(0XFFF4F6F8);
  static const backgroundCards = lightGrey;
  static const titles = Color(0xff4A4A4A);
  static const titlesSecundary = Color(0xFF9C9898);
  static const titles2 = Color(0xFFCDCBCB);
  static const success = Color(0xFF1DD973);
  static const orange = Color(0xFFFF7F00);

  static const botonIcons = Color(0xff969696);
  static const titleDrawer = Color(0xff969696);
  static const lineDrawer = Color(0xffCDCBCB);
  static const textAppBarSection = Color(0xff464646);
  static const negroTitles = Color(0xff494949);
  static const green = Color(0xff1DD973);
  static const backsnack = Color(0xff231F1F);
  static const speelchildColor = Color(0xffcdcbcb);
  static const secundareElizer = Color(0xff263340);

}

// final gradiantColors = [ColorsApp.green, ColorsApp.yellow];
// final gradiantColorsR = [ColorsApp.blue, ColorsApp.dark];

final lightTheme = ThemeData(
  textTheme: GoogleFonts.interTextTheme(),
  fontFamily: GoogleFonts.inter().fontFamily,
  colorScheme: const ColorScheme(
    primary: ColorsApp.orange,
    primaryContainer: ColorsApp.negroTitles,
    secondary: ColorsApp.secundareElizer,
    secondaryContainer: ColorsApp.backsnack,
    surface: Color(0XFFFFFFFF), //white
    background: ColorsApp.background,
    error: ColorsApp.danger,
    onPrimary: ColorsApp.titles, //letters
    onSecondary: ColorsApp.titlesSecundary,
    onSurface: Color(0xff5F6368),
    onBackground: ColorsApp.lightGrey,
    onPrimaryContainer: Color(0xff009df6),
    onSecondaryContainer: Color(0xfff0f3fc),
    // onInverseSurface: ColorsApp.success,
    onError: ColorsApp.red,

    brightness: Brightness.light,
  ),
);
