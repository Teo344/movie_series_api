import 'dart:convert';
import "package:http/http.dart" as http;
import "../../data/models/movie_model.dart";

class MovieDatasource {
  final String baseUrl = "https://devsapihub.com/api-movies";

Future<List<MovieModel>> fecthMovie(int limit, int offset) async {
  final url = Uri.parse("$baseUrl?limit=$limit&offset=$offset");

  final resp = await http.get(url);

  if (resp.statusCode != 200) {
    throw Exception("Error al consumir API Movie");
  }

  final data = jsonDecode(resp.body);

  final List results = data is List ? data : data["results"];

  return results.map((e) => MovieModel.fromJson(e)).toList();
}

}
