
import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/about_screen.dart';

class Routes {
  static const String home = '/';
  static const String about = '/about';

  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case home:
        return MaterialPageRoute(builder: (_) => const HomeScreen());
      case about:
        final args = settings.arguments as AboutScreenArgs?;
        return MaterialPageRoute(
          builder: (_) => AboutScreen(
            scaffoldColor: args?.scaffoldColor ?? Colors.white,
            appBarColor: args?.appBarColor ?? Colors.blue,
          ),
        );
      default:
        return MaterialPageRoute(builder: (_) => const Scaffold(body: Center(child: Text('No route'))));
    }
  }
}

class AboutScreenArgs {
  final Color scaffoldColor;
  final Color appBarColor;

  AboutScreenArgs({required this.scaffoldColor, required this.appBarColor});
}
