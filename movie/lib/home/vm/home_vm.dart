import 'package:flutter/material.dart';
import 'package:movie/home/model/movie_model.dart';
import 'package:movie/home/model/movie_detail_model.dart';
import 'package:movie/home/service/home_service.dart';
import 'package:movie/response.dart';

class HomeVm extends ChangeNotifier {
  final MovieService _movieService = MovieService();

  HomeVm() {
    fetchMovies("avengers");
  }

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  List<Movie> _movies = [];
  List<Movie> get movies => _movies;

  MovieDetail? _movieDetail;
  MovieDetail? get movieDetail => _movieDetail;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  /// 🔹 Fetch Movies
  Future<void> fetchMovies(String query) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    final result = await _movieService.searchMovies(query);

    if (result is Success) {
      _movies = result.resp as List<Movie>;
    } else if (result is Failure) {
      _errorMessage = result.resp.toString();
    }

    _isLoading = false;
    notifyListeners();
  }

  ///  Get Movie Details
  Future<void> getDetails(String imdbID) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    final result = await _movieService.getMovieDetails(imdbID);

    if (result is Success) {
      _movieDetail = result.resp as MovieDetail;
    } else if (result is Failure) {
      _errorMessage = result.resp.toString();
    }

    _isLoading = false;
    notifyListeners();
  }
}
