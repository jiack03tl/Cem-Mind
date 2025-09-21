import 'package:flutter/material.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        child: ListView(
          children: [
            ListTile(
              title: Text("test 1"),
            ),
            ListTile(
              title: Text("test 1"),
            ),
            ListTile(
              title: Text("test 1"),
            ),
          ],
        ),
      ),
      appBar: AppBar(
        title: Text("abc"),
      ),
    );
  }
}
