import 'package:flutter/material.dart';
import 'package:myfavoritesapplication/core/utils/app_utils.dart';
import 'package:myfavoritesapplication/features/providers/favorite_provider/my_favorite_provider.dart';
import 'package:myfavoritesapplication/widgets/post/post_widget.dart';
import 'package:provider/provider.dart';

class MyFavoritesView extends StatelessWidget {
  const MyFavoritesView({super.key});

  @override
  Widget build(BuildContext context) {
    final favoriteProviders = Provider.of<MyFavoritesProvider>(context);
    return Scaffold(
      appBar: AppBar(title: Text("My Favorite Posts"), centerTitle: true),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.symmetric(horizontal: appPadding),
              itemCount: favoriteProviders.myFavorites.length,
              itemBuilder: (context, index) {
                return Consumer<MyFavoritesProvider>(
                  builder: (context, value, child) {
                    final postNumber = value.myFavorites[index];

                    return PostWidget(
                      isSelected: true,
                      postNumber: postNumber,
                      onTap: () {
                        value.removeFavorites(postNumber);
                      },
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
