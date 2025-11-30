import 'package:flutter/material.dart';

import '../../domain/entities/movie.dart';
import '../../domain/usecases/get_movie_usecase.dart';

class MovieViewmodel extends ChangeNotifier {
  final GetMovieUsecase getMovies;

  MovieViewmodel(this.getMovies);

  List<Movie> allMovies = [];
  List<Movie> filteredMovies = [];

  bool loading = false;
  String? errorMessage;

  int page = 0;
  final int pageSize = 5;
  String searchText = "";

  String selectedGenre = "All";

  Future<void> loadMovie() async {
    loading = true;
    notifyListeners();

    try {
      allMovies = await getMovies();
      applyFilters();
    } catch (e) {
      errorMessage = "Error al cargar películas";
    }

    loading = false;
    notifyListeners();
  }

  void searchMovie(String text) {
    searchText = text.toLowerCase();
    applyFilters();
  }

  List<String> getGenres() {
    final genres = allMovies.map((m) => m.genre).toSet().toList();
    genres.insert(0, "All");
    return genres;
  }

  void applyFilters() {
    filteredMovies = allMovies.where((m) {
      final matchGenre = selectedGenre == "All" || m.genre == selectedGenre;
      final matchSearch = m.title.toLowerCase().contains(searchText);
      return matchGenre && matchSearch;
    }).toList();

    page = 0;
    notifyListeners();
  }

  List<Movie> get currentPageItems {
    final start = page * pageSize;
    final end = start + pageSize;
    return filteredMovies.sublist(
      start,
      end > filteredMovies.length ? filteredMovies.length : end,
    );
  }

  void nextPage() {
    if ((page + 1) * pageSize < filteredMovies.length) {
      page++;
      notifyListeners();
    }
  }

  void previousPage() {
    if (page > 0) {
      page--;
      notifyListeners();
    }
  }

  void changeGenre(String genre) {
    selectedGenre = genre;
    applyFilters();
  }
}
