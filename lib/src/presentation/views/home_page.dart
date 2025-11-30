import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../viewmodels/movie_viewmodel.dart';
import '../theme/app_theme.dart';
import '../widgets/search_input.dart';
import '../widgets/genre_filter_dropdown.dart';
import '../widgets/movie_list_item.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(
      () => Provider.of<MovieViewmodel>(context, listen: false).loadMovie(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<MovieViewmodel>(context);

    if (vm.loading) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(color: AppColors.primary),
        ),
      );
    }

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              AppColors.background,
              Color(0xFF020617),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // AppBar “custom” dentro del body para mantener el gradient
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Movie Viewer',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    IconButton(
                      onPressed: () {
                        // TODO: ajustes / perfil si quieres
                      },
                      icon: const Icon(Icons.person_outline),
                    ),
                  ],
                ),
              ),

              // 🔍 Buscador
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                child: SearchInput(
                  onChanged: vm.searchMovie,
                  hintText: 'Buscar película...',
                ),
              ),

              // 🔽 Filtro por género
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                child: GenreFilterDropdown(
                  genres: vm.getGenres(),
                  selected: vm.selectedGenre,
                  onChanged: vm.changeGenre,
                ),
              ),

              const SizedBox(height: 4),

              // Lista de películas
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.only(bottom: 8),
                  itemCount: vm.currentPageItems.length,
                  itemBuilder: (_, index) {
                    final movie = vm.currentPageItems[index];
                    return MovieListItem(
                      movie: movie,
                      onTap: () {
                        Navigator.pushNamed(
                          context,
                          "/detail",
                          arguments: movie,
                        );
                      },
                    );
                  },
                ),
              ),

              // Paginación moderna
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                decoration: const BoxDecoration(
                  color: Colors.black,
                  border: Border(
                    top: BorderSide(color: AppColors.divider),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.chevron_left),
                      color: vm.page > 0
                          ? AppColors.primary
                          : Colors.grey.shade700,
                      onPressed: vm.page > 0 ? vm.previousPage : null,
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Text(
                        'Página ${vm.page + 1}',
                        style: const TextStyle(
                          color: AppColors.textPrimary,
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.chevron_right),
                      color: (vm.page + 1) * vm.pageSize <
                              vm.filteredMovies.length
                          ? AppColors.primary
                          : Colors.grey.shade700,
                      onPressed: (vm.page + 1) * vm.pageSize <
                              vm.filteredMovies.length
                          ? vm.nextPage
                          : null,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
