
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

          _item(context, Icons.chat, 'Private Chats', 'Private Chat'),
          _item(context, Icons.groups, 'Group Conversations', 'Group Chat'),
          _item(context, Icons.call, 'Voice Calls', 'Voice Call'),
          _item(context, Icons.videocam, 'Video Calls', 'Video Call'),
          _item(context, Icons.image, 'Photos & Videos', 'Photos & Videos'),
          _item(context, Icons.settings, 'Settings', 'Settings'),
        ],
      ),
    );
  }

  Widget _item(
    BuildContext context,
    IconData icon,
    String name,
    String page,
  ) {
    return Card(
      color: const Color(0xFF1D2B42),
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(
          icon,
          color: Colors.lightBlueAccent,
        ),
        title: Text(name),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 16,
        ),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => FeaturePage(
                title: page,
                icon: icon,
              ),
            ),
          );
        },
      ),
    );
  }
}

class FeaturePage extends StatelessWidget {
  final String title;
  final IconData icon;

  const FeaturePage({
    super.key,
    required this.title,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF101827),
      appBar: AppBar(
        backgroundColor: const Color(0xFF17243A),
        title: Text(title),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(25),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 75,
                color: Colors.lightBlueAccent,
              ),
              const SizedBox(height: 25),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Welcome to ALPHA.\nThis feature is coming soon.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
