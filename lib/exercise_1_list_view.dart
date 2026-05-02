import 'package:flutter/material.dart';

class Exercise1ListView extends StatelessWidget {
  const Exercise1ListView({super.key});

  @override
  Widget build(BuildContext context) {
    // Dummy contacts data
    final List<Map<String, String>> contacts = [
      {'name': 'Alice Smith', 'phone': '555-0101'},
      {'name': 'Bob Jones', 'phone': '555-0102'},
      {'name': 'Charlie Brown', 'phone': '555-0103'},
      {'name': 'David Wilson', 'phone': '555-0104'},
      {'name': 'Eve Davis', 'phone': '555-0105'},
      {'name': 'Frank Miller', 'phone': '555-0106'},
      {'name': 'Grace Lee', 'phone': '555-0107'},
      {'name': 'Henry Taylor', 'phone': '555-0108'},
      {'name': 'Ivy Anderson', 'phone': '555-0109'},
      {'name': 'Jack Thomas', 'phone': '555-0110'},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Exercise 1: List View'),
      ),
      body: ListView.builder(
        itemCount: contacts.length,
        itemBuilder: (context, index) {
          final contact = contacts[index];
          return ListTile(
            leading: const CircleAvatar(
              child: Icon(Icons.person),
            ),
            title: Text(contact['name']!),
            subtitle: Text(contact['phone']!),
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Tapped on ${contact['name']}')),
              );
            },
          );
        },
      ),
    );
  }
}
