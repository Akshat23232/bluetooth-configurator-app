import 'package:flutter/material.dart';

class DeviceConfigScreen extends StatefulWidget {
  const DeviceConfigScreen({super.key});

  @override
  State<DeviceConfigScreen> createState() => _DeviceConfigScreenState();
}

class _DeviceConfigScreenState extends State<DeviceConfigScreen> {
  final TextEditingController _ssidController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _ipController = TextEditingController();

  void _sendDataToBluetooth() {
    // Simulate sending data over Bluetooth
    String ssid = _ssidController.text;
    String password = _passwordController.text;
    String ip = _ipController.text;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Sent to Bluetooth:\nSSID: $ssid\nPassword: $password\nIP: $ip')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Device Config')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _ssidController,
              decoration: const InputDecoration(labelText: 'WiFi SSID'),
            ),
            TextField(
              controller: _passwordController,
              decoration: const InputDecoration(labelText: 'WiFi Password'),
              obscureText: true,
            ),
            TextField(
              controller: _ipController,
              decoration: const InputDecoration(labelText: 'Device IP Address'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _sendDataToBluetooth,
              child: const Text('Send to Device (Simulated)'),
            ),
          ],
        ),
      ),
    );
  }
}
