import 'package:bloc/bloc.dart';
import 'package:learning/models/movie_model.dart';
import 'package:learning/services/movie_service.dart';
import 'package:meta/meta.dart';

part 'movies_state.dart';

class MoviesCubit extends Cubit<MoviesState> {
  MoviesCubit() : super(MoviesInitial());
  void fetchingmovies() async {
    emit(MoviesLoading());
    List<Description> movies = [];
    try {
      movies = await MovieService().getMoviesByName();
      emit(MoviesLoaded(movies));
    } catch (e) {
      emit(MoviesError(e.toString()));
    }
  }

  void getMoviesByName(String name) async {
    emit(MoviesLoading());
    List<Description> movies = [];
    try {
      movies = await MovieService().getMoviesByName(name: name);
      emit(MoviesLoaded(movies));
    } catch (e) {
      emit(MoviesError(e.toString()));
    }
  }
}
