
import 'package:flutter/material.dart';

void main() {
  runApp(const AlphaApp());
}

class AlphaApp extends StatelessWidget {
  const AlphaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ALPHA',
      theme: ThemeData.dark(),
      home: const AlphaHome(),
    );
  }
}

class AlphaHome extends StatelessWidget {
  const AlphaHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF101827),
      appBar: AppBar(
        backgroundColor: const Color(0xFF17243A),
        title: const Text(
          'ALPHA',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            letterSpacing: 2,
          ),
        ),
        actions: const [
          Icon(Icons.shield_outlined),
          SizedBox(width: 18),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'Welcome to ALPHA',
            style: TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Your private conversation space.',
            style: TextStyle(color: Colors.white70),
          ),
          const SizedBox(height: 30),
          _item(Icons.chat, 'Private Chats'),
          _item(Icons.groups, 'Group Conversations'),
          _item(Icons.call, 'Voice Calls'),
          _item(Icons.videocam, 'Video Calls'),
          _item(Icons.image, 'Photos & Videos'),
          _item(Icons.settings, 'Settings'),
        ],
      ),
    );
  }

  Widget _item(IconData icon, String name) {
    return Card(
      color: const Color(0xFF1D2B42),
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(icon, color: Colors.lightBlueAccent),
        title: Text(name),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {},
      ),
    );
  }
}
