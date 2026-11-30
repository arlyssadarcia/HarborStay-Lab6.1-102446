import 'package:flutter/material.dart';

import 'theme/harbor_theme.dart';
import 'screens/login_page.dart';

void main() {
  runApp(const HarborStayApp());
}

class HarborStayApp extends StatelessWidget {
  const HarborStayApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Harbor Stay',
      debugShowCheckedModeBanner: false,
      theme: buildHarborTheme(),
      home: const LoginPage(),
    );
  }
}
