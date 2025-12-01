import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:learning/models/movie_model.dart';
// import 'package:flutter/widgets.dart';
// import 'package:learning/models/movie.dart';

class MovieService {
  final Dio dio = Dio();
  // Future<List<Movie>> getMovies() async {
  //   List<Movie> movies = [];
  //   try {
  //     final response = await dio.get(
  //       'https://raw.githubusercontent.com/Beshlaw/movies-db/refs/heads/main/movies-db.json',
  //     );

  //     //debugPrint(response.data);
  //     Map<String, dynamic> dataDec = jsonDecode(response.data);
  //     List data = dataDec['movies'];
  //     movies = data.map((json) => Movie.fromJson(json)).toList();
  //     debugPrint('data done');
  //     debugPrint('$data');

  //     return movies;
  //   } catch (e) {
  //     print('Error: $e');
  //     return movies;
  //   }
  // }
  Future<List<Description>> getMoviesByName({String? name}) async {
    List<Description> movies = [];
    try {
      final response = await dio.get(
        'https://imdb.iamidiotareyoutoo.com/search',
        queryParameters: {"q": name ?? "Spiderman"},
      );
      MovieModel movieModel = MovieModel.fromJson(response.data);
      debugPrint('$movieModel');
      movies = movieModel.description;
    } catch (e) {
      debugPrint(e.toString());
    }
    return movies;
  }
}
