import 'package:flutter/material.dart';
import 'router.dart';

void main() => runApp(const CampusApp());

class CampusApp extends StatelessWidget {
  const CampusApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp.router(
    title: 'Campus App',
    theme: ThemeData(colorSchemeSeed: const Color(0xFF1F5C45)),
    routerConfig: router,
  );
}