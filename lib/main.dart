import 'package:contacts_list_view_tile/components/contact_bar.dart';
import 'package:contacts_list_view_tile/components/favorites.dart';
import 'package:flutter/material.dart';

import 'components/searching.dart';
import 'config/contacts_list.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home:  MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        bottom: false,
        top: false,
        child: Column(
          children: [
            ContactBar(),
            Searching(),
            Favorites(contacts: contacts),
          ],
        )
    ),
    );
  }
}
