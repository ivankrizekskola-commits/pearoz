import 'package:flutter/material.dart';

import 'screens/screen_list.dart';

void main() {
  runApp(const MangatekaApp());
}

class MangatekaApp extends StatelessWidget {
  const MangatekaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mangateka',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.indigo),
      home: const ListScreen(),
    );
  }
}
