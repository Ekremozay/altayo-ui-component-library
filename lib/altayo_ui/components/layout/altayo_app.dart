import 'package:flutter/material.dart';

import '../../theme/altayo_theme.dart';

class AltayoApp extends StatelessWidget {
  const AltayoApp({
    super.key,
    required this.title,
    this.home,
    this.routes = const {},
    this.initialRoute,
    this.debugShowCheckedModeBanner = false,
  });

  final String title;
  final Widget? home;
  final Map<String, WidgetBuilder> routes;
  final String? initialRoute;
  final bool debugShowCheckedModeBanner;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: title,
      debugShowCheckedModeBanner: debugShowCheckedModeBanner,
      theme: AltayoTheme.light(),
      darkTheme: AltayoTheme.dark(),
      home: home,
      routes: routes,
      initialRoute: initialRoute,
    );
  }
}
