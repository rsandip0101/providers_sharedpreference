import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeProvider extends ChangeNotifier{

  ThemeProvider(){
  themeread();
}



bool isdark = false;

ThemeMode get thememodenew =>
     isdark? ThemeMode.dark : ThemeMode.light;

void toggletheme()async{
isdark =! isdark;
final prefs = await SharedPreferences.getInstance();
await prefs.setBool('darkmode', isdark);
notifyListeners();

}

void themeread()async{
  final prefs = await SharedPreferences.getInstance();
  isdark = prefs.getBool('darkmode')??false;
  notifyListeners();
}

}