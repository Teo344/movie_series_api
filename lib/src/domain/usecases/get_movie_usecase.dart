import '../entities/movie.dart';
import '../../data/repositories/movie_repository_impl.dart';

class GetMovieUsecase {
  final MovieRepositoryImpl repository;
  GetMovieUsecase(this.repository);

  Future<List<Movie>> call(){
    return repository.getMovies(limit: 10, offset: 0);
  }
}