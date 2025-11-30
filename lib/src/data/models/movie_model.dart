import '../../domain/entities/movie.dart';

class MovieModel extends Movie {
  MovieModel({
    required int id,
    required String title,
    required String description,
    required int year,
    required String image,
    required String genre,
    required double stars,
  }) : super(
          id: id,
          title: title,
          description: description,
          year: year,
          image: image,
          genre: genre,
          stars: stars,
        );

  factory MovieModel.fromJson(Map<String, dynamic> json) {
    return MovieModel(
      id: json["id"],
      title: json["title"],
      description: json["description"],
      year: json["year"],
      image: json["image_url"],  
      genre: json["genre"],
      stars: (json["stars"] as num).toDouble(),
    );
  }
}
