import 'package:flutter/material.dart';

void main() {
  runApp(const AccessibilityReproApp());
}

class AccessibilityReproApp extends StatelessWidget {
  const AccessibilityReproApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'iOS Accessibility Repro',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
      ),
      home: const AccessibilityReproScreen(),
    );
  }
}

class AccessibilityReproScreen extends StatefulWidget {
  const AccessibilityReproScreen({super.key});

  @override
  State<AccessibilityReproScreen> createState() =>
      _AccessibilityReproScreenState();
}

class _AccessibilityReproScreenState extends State<AccessibilityReproScreen> {
  final TextEditingController nameController = TextEditingController();
  bool marketingEnabled = true;

  @override
  void dispose() {
    nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Flutter profile')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            const Text(
              'Accessibility repro',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 12),
            const Text(
              'Inspect this screen with VoiceOver or Accessibility Inspector.',
            ),
            const SizedBox(height: 24),
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Display name',
              ),
            ),
            const SizedBox(height: 16),
            SwitchListTile(
              title: const Text('Marketing emails'),
              subtitle: const Text('A native accessibility node should exist.'),
              value: marketingEnabled,
              onChanged: (value) {
                setState(() {
                  marketingEnabled = value;
                });
              },
            ),
            const SizedBox(height: 16),
            ElevatedButton(onPressed: () {}, child: const Text('Save profile')),
          ],
        ),
      ),
    );
  }
}
