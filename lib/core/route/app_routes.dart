import 'package:flutter/cupertino.dart';
import 'package:my_quotes/feature/add_quotes/view/add_quotes_screen.dart';
import 'package:my_quotes/feature/home_screen/view/my_home_screen.dart';

class AppRoutes {
  static String homeScreen ="/";
  static String addQuotes ="/add_quotes";

static Map< String ,WidgetBuilder> appRountMap() => {
  homeScreen: (context)=> MyHomeScreen(),
  addQuotes : (context)=>AddQuotesScreen(),
  };
}