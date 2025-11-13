import 'package:flutter/material.dart';
import 'package:myfavoritesapplication/features/providers/favorite_provider/my_favorite_provider.dart';
import 'package:myfavoritesapplication/features/view/favorites/my_favorites_view.dart';
import 'package:myfavoritesapplication/widgets/post/post_widget.dart';
import 'package:provider/provider.dart';

import '../../../core/utils/app_utils.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        child: Padding(
          padding: EdgeInsets.only(
            left: appPadding,
            top: MediaQuery.of(context).size.height * 0.1,
          ),
          child: GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => MyFavoritesView()),
              );
            },
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.favorite),
                SizedBox(width: 12),
                Text(
                  "Favorites",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
        ),
      ),
      appBar: AppBar(
        title: Text("My Favorite App"),
        centerTitle: true,
        actionsPadding: EdgeInsets.only(right: appPadding),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.all(appPadding),
              itemCount: 100,
              itemBuilder: (context, index) {
                return Consumer<MyFavoritesProvider>(
                  builder: (context, value, child) {
                    return PostWidget(
                      isSelected: value.myFavorites.contains(index),
                      postNumber: index,
                      onTap: () {
                        if (value.myFavorites.contains(index)) {
                          value.removeFavorites(index);
                        } else {
                          value.addFavorites(index);
                        }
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
