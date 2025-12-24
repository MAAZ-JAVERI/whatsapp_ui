import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: WhatsAppHome(),
    );
  }
}

class WhatsAppHome extends StatelessWidget {
  const WhatsAppHome({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: const Color(0xFF075E54),
          title: const Text("WhatsApp"),
          actions: const [
            Icon(Icons.camera_alt),
            SizedBox(width: 15),
            Icon(Icons.search),
            SizedBox(width: 10),
            Icon(Icons.more_vert),
          ],
          bottom: const TabBar(
            tabs: [
              Tab(text: "CHATS"),
              Tab(text: "STATUS"),
              Tab(text: "CALLS"),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            ChatsScreen(),
            StatusScreen(),
            CallsScreen(),
          ],
        ),
      ),
    );
  }
}

//////////////////// CHATS SCREEN ////////////////////

class ChatsScreen extends StatelessWidget {
  const ChatsScreen({super.key});

  final List<Map<String, String>> chats = const [
    {"name": "Asad", "message": "hii", "time": "9:45 AM"},
    {"name": "Ali", "message": "kaam bhej do", "time": "8:20 AM"},
    {"name": "sarim", "message": "Ok ", "time": "Yesterday"},
    {"name": "miran", "message": "indoor tomorrow??", "time": "Yesterday"},
    {"name": "Hassan", "message": "Kal ao hai", "time": "Mon"},
    {"name": "raahim", "message": " ????? ", "time": "Mon"},
    {"name": "Bilal", "message": "Good luck ", "time": "Sun"},
    {"name": "Zain", "message": "tuesday plan done!!", "time": "Sun"},
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: chats.length,
      itemBuilder: (context, index) {
        return ListTile(
          leading: const CircleAvatar(child: Icon(Icons.person)),
          title: Text(
            chats[index]["name"]!,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          subtitle: Text(chats[index]["message"]!),
          trailing: Text(chats[index]["time"]!),
        );
      },
    );
  }
}

//////////////////// STATUS SCREEN ////////////////////

class StatusScreen extends StatelessWidget {
  const StatusScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        ListTile(
          leading: CircleAvatar(child: Icon(Icons.person)),
          title: Text("My Status"),
          subtitle: Text("Tap to add status update"),
        ),
        Divider(),
        ListTile(
          leading: CircleAvatar(child: Icon(Icons.person)),
          title: Text("Asad"),
          subtitle: Text("Today, 10:30 AM"),
        ),
        ListTile(
          leading: CircleAvatar(child: Icon(Icons.person)),
          title: Text("Sarim"),
          subtitle: Text("Yesterday, 8:00 PM"),
        ),
      ],
    );
  }
}

//////////////////// CALLS SCREEN ////////////////////

class CallsScreen extends StatelessWidget {
  const CallsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        ListTile(
          leading: CircleAvatar(child: Icon(Icons.person)),
          title: Text("Ali"),
          subtitle: Text("Outgoing • Today"),
          trailing: Icon(Icons.call),
        ),
        ListTile(
          leading: CircleAvatar(child: Icon(Icons.person)),
          title: Text("miran"),
          subtitle: Text("Incoming • Yesterday"),
          trailing: Icon(Icons.call),
        ),
      ],
    );
  }
}
