import 'package:flutter/material.dart';
import 'package:learning/Screens/home_screen.dart';
import 'package:learning/models/movie_model.dart';

class FavouriteScreen extends StatefulWidget {
  const FavouriteScreen({super.key});

  @override
  State<FavouriteScreen> createState() => _FavouriteScreenState();
}

class _FavouriteScreenState extends State<FavouriteScreen> {
  List<Description> movies = [];
  @override
  Widget build(BuildContext context) {
    return movies.isEmpty
        ? Center(child: Text('No Favorites Yet!'))
        : ListView.builder(
            itemBuilder: (context, index) {
              return HMovieCard(movie: movies[index]);
            },
            itemCount: movies.length,
          );
  }
}
