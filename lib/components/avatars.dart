import 'package:contacts_list_view_tile/config/contacts_list.dart';
import 'package:flutter/material.dart';

class FavoriteAvatars extends StatelessWidget {
  final String image;
  final bool isOnline;
  final bool isFavorite;
  const FavoriteAvatars({super.key, required this.image, required this.isOnline, required this.isFavorite});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        CircleAvatar(
          radius: 32,
          backgroundImage: AssetImage(image),
        ),
        if(isOnline && isFavorite)Positioned(
            bottom: 2,
            child: Container(
              width: 16,
            height: 16,
              decoration: BoxDecoration(
                color: Colors.green,shape: BoxShape.circle,
                border: Border.all(color: Colors.black,width: 2)
              ),
            ))
      ],
    );
  }
}
