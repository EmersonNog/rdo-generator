import 'package:flutter/cupertino.dart';
import 'package:rdo/pages/home.dart'; 

class Routes {
  static Map<String, Widget Function(BuildContext context)> routes =
      <String, WidgetBuilder>{
    '/home': (context) => const HomePage(), 
  };

  static String initialRoute = '/home';
}