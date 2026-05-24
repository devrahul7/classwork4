import 'package:classwork4/theme/theme_data.dart';
import 'package:classwork4/views/dashboardscreen_view.dart';
import 'package:flutter/material.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      theme: getApplicationTheme() ,
      home: DashboardscreenView(),
    );
  }
}
