import 'package:flutter/material.dart';

const Color kAppPage = Color(0xFFF8F4ED);
const Color kMenuColor = Color(0xFFEFE9DE);
const TextStyle kTextStyle = TextStyle(fontSize: 23, color: Color(0xFF1A1208));
const Color kActiveBar = Color(0xFF6B7A42);
const Color kInactiveBar = Color(0xFF9E9E9E);
const double kAyahSize = 26;
const double kAyahEnSize = 18;
const Color kMadaniah = Colors.green;

class AppTheme {
  //light colors
  static const Color light1 = Color(0xFFE5DDD0);
  static const Color light2 = Color(0xFFEFE9DE);
  static const Color light3 = Color(0xFFE5DDD0);
  static const Color kTextColor = Color(0xFF1A1208);
  static const Color kMutedLight = Color(0xFF6B5E4A);

  //dark colors
  static const Color dark1 = Color(0xFF0D1117);
  static const Color dark2 = Color(0xFF161B22);
  static const Color dark3 = Color(0xFF1E2530);
  static const Color dark4 = Color(0xFF252D3A);
  static const Color textDark = Color(0xFFE8DCC8);
  static const Color textMutedDark = Color(0xFF8B9AB0);

  static const Color goldDark = Color(0xFF8B6914);
  static const Color kGold = Color(0xFFC9A84C);

  static ThemeData light() =>
      ThemeData(brightness: Brightness.light, scaffoldBackgroundColor: light1);

  static ThemeData dark() =>
      ThemeData(brightness: Brightness.dark, scaffoldBackgroundColor: dark1);
}
