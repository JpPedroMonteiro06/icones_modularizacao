import 'package:flutter/material.dart';
import 'package:device_preview/device_preview.dart';
import './pages/tela_home.dart';

void main() {
  runApp(DevicePreview(
    builder: (context) => MeuApp(),
  ));
}

class MeuApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Meu App de Ícones',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          secondary: Colors.redAccent,
        ),
        scaffoldBackgroundColor: const Color(0xFFF3F0FA),
      ),
      home: TelaHome(),
    );
  }
}
