import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:learning/Screens/home_screen.dart';
import 'package:learning/controller/cubit/movies_cubit.dart';
import 'package:learning/models/movie_model.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});
  static const String routeName = '/Search_screen';

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  TextEditingController searchController = TextEditingController();

  List<Description> movies = [];
  String search = '';
  @override
  void initState() {
    debugPrint(searchController.text);
    search = searchController.text;
    if (search.isNotEmpty) {
      context.read<MoviesCubit>().getMoviesByName(search);
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    debugPrint(searchController.text);
    search = searchController.text;
    if (search.isNotEmpty) {
      context.read<MoviesCubit>().getMoviesByName(search);
    }

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 2,
        centerTitle: true,
        title: Text(
          'FilmKu',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: searchController,
              onChanged: (value) {
                search = value;
                if (search.isNotEmpty) {
                  context.read<MoviesCubit>().getMoviesByName(search);
                }
              },
              decoration: InputDecoration(
                hintText: 'Search for movie',
                prefixIcon: Icon(Icons.search),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.blueAccent),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey),
                ),
              ),
            ),
            SizedBox(height: 16),
            BlocBuilder<MoviesCubit, MoviesState>(
              builder: (context, state) {
                if (state is MoviesLoaded) {
                  movies = state.movies;
                  return Expanded(
                    child: ListView.builder(
                      itemBuilder: (context, index) {
                        return HMovieCard(movie: movies[index]);
                      },
                      itemCount: movies.length,
                    ),
                  );
                } else if (state is MoviesLoading) {
                  return Center(child: CircularProgressIndicator());
                } else {
                  return SizedBox();
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
