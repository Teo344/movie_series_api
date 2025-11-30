import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../viewmodels/movie_viewmodel.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() =>
        Provider.of<MovieViewmodel>(context, listen: false).loadMovie());
  }

  static const Color darkBackground = Color(0xFF121212);
  static const Color accentRed = Color(0xFFBB0000);
  static const Color lightText = Colors.white70;

  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<MovieViewmodel>(context);

    if (vm.loading) {
      return const Scaffold(
        backgroundColor: darkBackground,
        body: Center(
          child: CircularProgressIndicator(color: accentRed),
        ),
      );
    }

    return Scaffold(
      backgroundColor: darkBackground,
      appBar: AppBar(
        title: const Text(
          "Movie Viewer",
          style: TextStyle(color: lightText, fontWeight: FontWeight.bold),
        ),
        backgroundColor: darkBackground,
        elevation: 0,
      ),

      body: Column(
        children: [

          // 🔍 BUSCADOR
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            child: TextField(
              onChanged: vm.searchMovie,
              style: const TextStyle(color: lightText),
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search, color: accentRed),
                hintText: "Buscar película...",
                hintStyle: const TextStyle(color: Colors.white54),
                filled: true,
                fillColor: Colors.black,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: accentRed),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: accentRed),
                ),
              ),
            ),
          ),

          // 🔽 FILTRO POR GÉNERO
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 6.0),
            child: DropdownButtonFormField<String>(
              value: vm.selectedGenre,
              isExpanded: true,
              dropdownColor: darkBackground,
              style: const TextStyle(color: lightText, fontSize: 16),
              icon: const Icon(Icons.arrow_drop_down, color: accentRed),
              decoration: InputDecoration(
                contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                filled: true,
                fillColor: darkBackground,
                labelText: 'Filtrar por Género',
                labelStyle: const TextStyle(color: lightText),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10.0),
                  borderSide: const BorderSide(color: accentRed),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10.0),
                  borderSide: const BorderSide(color: accentRed, width: 2),
                ),
              ),
              items: vm.getGenres()
                  .map((g) => DropdownMenuItem(value: g, child: Text(g)))
                  .toList(),
              onChanged: (value) => vm.changeGenre(value!),
            ),
          ),

          // LISTA
          Expanded(
            child: ListView.builder(
              itemCount: vm.currentPageItems.length,
              itemBuilder: (_, index) {
                final movie = vm.currentPageItems[index];

                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                  child: ListTile(
                    tileColor: Colors.black45,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)),
                    leading: Image.network(
                      movie.image,
                      width: 60,
                      height: 90,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        width: 60,
                        height: 90,
                        color: Colors.grey,
                        child: const Icon(Icons.error, color: lightText),
                      ),
                    ),
                    title: Text(
                      movie.title,
                      style:
                          const TextStyle(color: lightText, fontWeight: FontWeight.w600),
                    ),
                    subtitle: Text(
                      "Género: ${movie.genre}",
                      style: const TextStyle(color: Colors.white54),
                    ),
                    trailing: const Icon(Icons.arrow_forward_ios,
                        color: accentRed, size: 20),
                    onTap: () {
                      Navigator.pushNamed(context, "/detail", arguments: movie);
                    },
                  ),
                );
              },
            ),
          ),

          // PAGINACIÓN
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            color: Colors.black,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  icon: const Icon(Icons.arrow_back_ios, size: 18),
                  color: accentRed,
                  onPressed: vm.page > 0 ? vm.previousPage : null,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Text(
                    "Página ${vm.page + 1}",
                    style: const TextStyle(
                        color: lightText,
                        fontWeight: FontWeight.bold,
                        fontSize: 16),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.arrow_forward_ios, size: 18),
                  color: accentRed,
                  onPressed: (vm.page + 1) * vm.pageSize < vm.filteredMovies.length
                      ? vm.nextPage
                      : null,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
