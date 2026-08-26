import 'package:flutter/widgets.dart';

import 'screens/main_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return WidgetsApp(
      color: const Color(0xFF3333FF),
      debugShowCheckedModeBanner: false,
      builder: (context, child) => const MainScreen(),
    );
  }
}
