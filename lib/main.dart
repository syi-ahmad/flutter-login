import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/cart_provider.dart';
import 'package:material_ui/material_ui.dart';

import 'pages/login.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => CartProvider(),
      child: const KasirApp(),
    ),
  );
}

class KasirApp extends StatelessWidget {
  const KasirApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aplikasi Kasir',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Color(0xFF5A3FD6)),
        scaffoldBackgroundColor: Color(0xFFF7F5FA),
        useMaterial3: true,
      ),
      home: const LoginPage(),
    );
  }
}
