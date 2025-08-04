import 'package:flutter/material.dart';
import 'login_screen.dart';
import 'device_config_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bluetooth Configurator',
      theme: ThemeData(primarySwatch: Colors.blue),
      initialRoute: '/', // 👈 This tells it to open Login first
      routes: {
        '/': (context) => const LoginScreen(), // Login screen
        '/config': (context) => const DeviceConfigScreen(), // Device config screen
      },
    );
  }
}
