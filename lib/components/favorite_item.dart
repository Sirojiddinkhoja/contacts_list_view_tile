import 'package:contacts_list_view_tile/components/avatars.dart';
import 'package:flutter/material.dart';

import '../config/contact.dart';


class FavoriteItem extends StatelessWidget {
  final Contact contact;
  const FavoriteItem({super.key, required this.contact});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 70,
      child: Column(
        children: [
          FavoriteAvatars(image: contact.image, isOnline: contact.online, isFavorite: contact.favorite),
          SizedBox(height: 8,),
          Text(contact.name,style: TextStyle(color: Colors.white,fontSize: 14),)
        ],
      ),
    );
  }
}
