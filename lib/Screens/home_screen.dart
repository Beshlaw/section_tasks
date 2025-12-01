import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:learning/Screens/details_screen.dart';
import 'package:learning/Screens/user_screen.dart';
import 'package:learning/controller/cubit/movies_cubit.dart';
import 'package:learning/models/movie_model.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});
  static const String routeName = '/main_screen';

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  List<Description> movies = [];
  @override
  Widget build(BuildContext context) {
    context.read<MoviesCubit>().fetchingmovies();
    return BlocBuilder<MoviesCubit, MoviesState>(
      builder: (context, state) {
        if (state is MoviesLoading) {
          return Center(child: CircularProgressIndicator());
        } else if (state is MoviesLoaded) {
          movies = state.movies;
          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                ShowMoreHead(title: 'Now Showing'),
                SizedBox(height: 8),
                SizedBox(
                  height: 260,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) {
                      var movie = movies[index];
                      return VMovieCard(movie: movie);
                    },
                    itemCount: movies.length,
                  ),
                ),

                SizedBox(height: 16),
                ShowMoreHead(title: 'Popular'),
                Expanded(
                  child: ListView.builder(
                    itemBuilder: (context, index) {
                      var movie = movies[index];
                      return HMovieCard(movie: movie);
                    },
                    itemCount: movies.length,
                  ),
                ),
              ],
            ),
          );
        } else if (state is MoviesError) {
          return Center(child: Text('Error: ${state.message}'));
        } else {
          return Center(
            child: ElevatedButton(
              onPressed: () {
                context.read<MoviesCubit>().fetchingmovies();
              },
              child: Text('Load Movies'),
            ),
          );
        }
      },
    );
  }
}

class CustomNavBar extends StatelessWidget {
  const CustomNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.5),
            spreadRadius: 2,
            blurRadius: 16,
            offset: Offset(0, 0),
          ),
        ],
      ),
      height: 72,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                onPressed: () {
                  Navigator.pushReplacementNamed(context, Homescreen.routeName);
                },
                icon: Icon(Icons.home, color: Colors.blue),
              ),
              IconButton(onPressed: () {}, icon: Icon(Icons.favorite)),
              IconButton(
                onPressed: () async {
                  Navigator.pushReplacementNamed(context, UserScreen.routeName);
                },
                icon: Icon(Icons.person),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class HMovieCard extends StatelessWidget {
  const HMovieCard({super.key, required this.movie});

  final Description movie;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: InkWell(
        onTap: () {
          Navigator.pushNamed(
            context,
            DetailsScreen.routeName,
            arguments: movie,
          );
        },
        child: Row(
          children: [
            Card(
              elevation: 6,
              child: ClipRRect(
                borderRadius: BorderRadiusGeometry.circular(4),
                child: Image.network(
                  fit: BoxFit.cover,
                  movie.imgPoster,
                  height: 150,
                  width: 100,
                ),
              ),
            ),
            SizedBox(width: 8),
            Expanded(
              child: SizedBox(
                height: 150,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      movie.title,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Row(
                      children: [
                        Icon(Icons.star, color: Colors.amber, size: 18),
                        Text(
                          'Rank ${movie.rank} IMDB',
                          style: TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                    Row(children: [CategoryBox(category: 'Movies')]),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CategoryBox extends StatelessWidget {
  const CategoryBox({super.key, required this.category});
  final String category;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(4.0),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(999),
          color: Colors.blueAccent.withValues(alpha: 0.3),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4),
          child: Text(category, style: TextStyle(color: Colors.blue)),
        ),
      ),
    );
  }
}

class VMovieCard extends StatelessWidget {
  const VMovieCard({super.key, required this.movie});

  final Description movie;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: InkWell(
        onTap: () {
          Navigator.pushNamed(
            context,
            DetailsScreen.routeName,
            arguments: movie,
          );
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              elevation: 6,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: Image.network(
                  movie.imgPoster,
                  height: 200,
                  width: 130,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SizedBox(height: 8),
            SizedBox(
              width: 130,
              child: Text(
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                movie.title,
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
              ),
            ),
            SizedBox(height: 4),
            Row(
              children: [
                Icon(Icons.star, color: Colors.amber, size: 18),
                Text(
                  'Rank ${movie.rank} IMDB',
                  style: TextStyle(color: Colors.grey),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class ShowMoreHead extends StatelessWidget {
  const ShowMoreHead({super.key, required this.title});
  final String title;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        OutlinedButton(
          onPressed: () {},
          style: OutlinedButton.styleFrom(
            minimumSize: Size.zero,
            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            foregroundColor: Colors.grey,
            side: BorderSide(color: Colors.grey),
          ),
          child: Text('See More'),
        ),
      ],
    );
  }
}
