import 'package:flutter/material.dart';
import 'migration/local_storage.dart';

class ShowDataScreen extends StatefulWidget {
  const ShowDataScreen({super.key});

  @override
  State<ShowDataScreen> createState() => _ShowDataScreenState();
}

class _ShowDataScreenState extends State<ShowDataScreen> {
  String? name, age, email;

  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> load() async {
    final storage = LocalStorage();
    name = await storage.get("name");
    age = await storage.get("age");
    email = await storage.get("email");
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Migrated Data")),
      body: Center(
        child: Column(
          crossAxisAlignment: .start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            SizedBox(height: 40),
            buildText('Name', name ?? 'null'),
            SizedBox(height: 20),
            buildText('Age', age ?? 'null'),
            SizedBox(height: 20),
            buildText('Email', email ?? 'null'),
          ],
        ),
      ),
    );
  }

  Widget buildText(String label, String? value) {
    return Text(
      "$label: ${value ?? 'null'}",
      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
      textAlign: TextAlign.center,
    );
  }
}
