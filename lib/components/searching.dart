import 'package:flutter/material.dart';

class Searching extends StatelessWidget {
  const Searching({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: EdgeInsets.symmetric(horizontal: 10,vertical: 20),
        child: TextField(
          decoration: InputDecoration(
            hint: Text("Search",style: TextStyle(color: Colors.grey.shade500,fontSize: 16),),
            prefixIcon: Icon(Icons.search,color: Colors.grey.shade500,),
            filled: true,
            fillColor:Color(0xff333333),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(30),
              borderSide: BorderSide.none
            )

          ),
        ),
    );
  }
}

class CupertinoColors {
}
