import 'package:contacts_list_view_tile/components/avatars.dart';
import 'package:contacts_list_view_tile/components/favorite_item.dart';
import 'package:contacts_list_view_tile/config/contacts_list.dart';
import 'package:flutter/material.dart';

import '../config/contact.dart';

class Favorites extends StatelessWidget {
  final List<Contact>contacts;
  Favorites({super.key, required this.contacts,});
  late final favorites=contacts.where((c)=>c.favorite).toList();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(alignment: Alignment.centerLeft,
            padding: EdgeInsets.only(left: 10,bottom: 30),
            child: Text("Favorites",
              style: TextStyle(color: Colors.white,fontSize: 18,fontWeight: FontWeight.w600),)),
        SizedBox(height: 16,),
        SizedBox(height: 95,
            child:ListView.separated(
                itemBuilder: (c,i){
                  return FavoriteItem(contact: favorites[i]);
                },
                separatorBuilder: (_,_)=>SizedBox(width: 8,), itemCount: contacts.where((c)=>c.favorite).length)
          )
        ],
    );
  }
}
