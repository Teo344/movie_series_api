import '../../domain/entities/movie.dart';
import '../../data/datasources/movie_datasource.dart';

class MovieRepositoryImpl {
  final MovieDatasource datasource;
  MovieRepositoryImpl(this.datasource);

  Future <List <Movie>> getMovies({int limit = 5 , int offset =0 })async{
    return datasource.fecthMovie(limit, offset);
  }
}