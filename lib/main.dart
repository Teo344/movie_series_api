import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'src/data/datasources/movie_datasource.dart';
import 'src/data/repositories/movie_repository_impl.dart';
import 'src/domain/usecases/get_movie_usecase.dart';
import 'src/presentation/viewmodels/movie_viewmodel.dart';
import 'src/presentation/routes/app_routes.dart';
import 'src/presentation/theme/app_theme.dart'; // 👈 nuevo import

void main() {
  final datasource = MovieDatasource();
  final repository = MovieRepositoryImpl(datasource);
  final usecase = GetMovieUsecase(repository);

  runApp(MyApp(usecase: usecase));
}

class MyApp extends StatelessWidget {
  final GetMovieUsecase usecase;

  const MyApp({super.key, required this.usecase});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => MovieViewmodel(usecase),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        routes: AppRoutes.routes,
        initialRoute: "/",
        theme: AppTheme.darkTheme, // 👈 usamos nuestro tema
      ),
    );
  }
}
