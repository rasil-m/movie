import 'package:dio/dio.dart';
import 'package:movie/home/model/movie_detail_model.dart';
import 'package:movie/home/model/movie_model.dart';
import 'package:movie/response.dart';
import 'package:movie/utils.dart';

class MovieService {
  final Dio _dio = Dio();

  /// 🔹 Search Movies
  Future<Object> searchMovies(String query, {int page = 1}) async {
    try {
      final response = await _dio.get(
        BASE_URL,
        queryParameters: {
          "apikey": API_KEY,
          "s": query,
          "page": page,
        },
      );

      if (response.statusCode == 200 && response.data["Response"] == "True") {
        final List<Movie> loadedMovies = (response.data["Search"] as List)
            .map((json) => Movie.fromJson(json))
            .toList();

        return Success(code: "200", resp: loadedMovies);
      } else {
        return Failure(
          code: "400",
          resp: response.data["Error"] ?? "Unknown Error",
        );
      }
    } on DioException catch (e) {
      return Failure(code: "500", resp: e.message ?? "Network Error");
    } catch (e) {
      return Failure(code: "500", resp: e.toString());
    }
  }

  /// 🔹 Get Movie Details
  Future<Object> getMovieDetails(String imdbID) async {
    try {
      final response = await _dio.get(
        BASE_URL,
        queryParameters: {
          "apikey": API_KEY,
          "i": imdbID,
          "plot": "full",
        },
      );

      if (response.statusCode == 200 && response.data["Response"] == "True") {
        final detail = MovieDetail.fromJson(response.data);
        return Success(code: "200", resp: detail);
      } else {
        return Failure(
          code: "400",
          resp: response.data["Error"] ?? "Unknown Error",
        );
      }
    } on DioException catch (e) {
      return Failure(code: "500", resp: e.message ?? "Network Error");
    } catch (e) {
      return Failure(code: "500", resp: e.toString());
    }
  }

  // detail screen

  Future<Object> movieDetails(String imdbID) async {
    try {
      final response = await _dio.get(
        BASE_URL,
        queryParameters: {
          "apikey": API_KEY,
          "i": imdbID,
          "plot": "full",
        },
      );

      if (response.statusCode == 200 && response.data["Response"] == "True") {
        final movieDetail = MovieDetail.fromJson(response.data);
        return Success(code: "200", resp: movieDetail);
      } else {
        return Failure(
          code: "400",
          resp: response.data["Error"] ?? "Unknown Error",
        );
      }
    } on DioException catch (e) {
      return Failure(code: "500", resp: e.message ?? "Network Error");
    } catch (e) {
      return Failure(code: "500", resp: e.toString());
    }
  }
}
