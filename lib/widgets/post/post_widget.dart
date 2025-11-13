import 'package:flutter/material.dart';
import 'package:myfavoritesapplication/core/utils/app_utils.dart';

class PostWidget extends StatelessWidget {
  final bool isSelected;
  final int postNumber;
  final VoidCallback onTap;

  const PostWidget({
    super.key,
    required this.isSelected,
    required this.postNumber,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: appPadding, vertical: 10),
      margin: EdgeInsets.only(bottom: appPadding),
      // height: MediaQuery.of(context).size.height * 0.18,
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.lightBlueAccent, Colors.blueGrey],
          stops: [0.2, 1],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(25),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "Post $postNumber",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
          InkWell(
            onTap: onTap,
            child: Icon(
              isSelected ? Icons.favorite : Icons.favorite_outline,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}
