import 'package:flutter/material.dart';

class ContactBar extends StatelessWidget {
  const ContactBar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.transparent,
      title: Padding(
        padding: const EdgeInsets.only(left: 20),
        child: Text("Contacts",
          style: TextStyle(fontSize: 30,color: Colors.white,fontWeight: FontWeight.w600),
        ),
      ),
      centerTitle: false,
      automaticallyImplyLeading: false,
      actions: [IconButton(onPressed: (){},padding: EdgeInsets.only(right: 10),
          icon: Icon(Icons.add_box_rounded,size: 45,color: Colors.white,))],
    );
  }
}
