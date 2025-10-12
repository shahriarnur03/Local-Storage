import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late Box box = Hive.box("Nur");

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Hive')),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          box.put("name", "Shahriar");
          box.put("age", 20);
          setState(() {});
        },
        child: Icon(Icons.add),
      ),
      body: Column(
        children: [
          FutureBuilder(
            future: Hive.openBox("Nur"),
            builder: (context, snapshot) {
              return Column(
                children: [
                  ListTile(
                    title: Text('Name: ${box.get("name") ?? "No data"}'),
                    subtitle: Text('Age: ${box.get("age") ?? "No data"}'),
                    trailing: IconButton(
                      onPressed: () {
                        snapshot.data!.delete("name");
                        setState(() {});
                      },
                      icon: Icon(Icons.edit),
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
