import 'package:flutter/material.dart';
import '../../domain/entities/movie.dart'; // Asegúrate de que esta ruta sea correcta

class DetailPage extends StatelessWidget {
  const DetailPage({super.key});

  // Paleta de Colores
  static const Color darkBackground = Color(0xFF121212); // Fondo principal
  static const Color accentRed = Color(0xFFBB0000); // Rojo de acento
  static const Color lightText = Colors.white; // Texto principal
  static const Color cardColor = Color(0xFF1A1A1A); // Contenedores de información
  static const Color ratingColor = Colors.amber; // Color para las estrellas

  @override
  Widget build(BuildContext context) {
    final Movie movie = ModalRoute.of(context)!.settings.arguments as Movie;
    
    final Size screenSize = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: darkBackground,
      
      appBar: AppBar(
        backgroundColor: Colors.transparent, 
        elevation: 0,
        iconTheme: const IconThemeData(color: lightText), // Ícono de flecha blanco
      ),
      
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: screenSize.height * 0.45, // 45% del alto de la pantalla
              width: double.infinity,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: NetworkImage(movie.image),
                  fit: BoxFit.cover,
                  colorFilter: ColorFilter.mode(
                    darkBackground.withOpacity(0.3), 
                    BlendMode.darken
                  ),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      movie.title,
                      style: const TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: lightText,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.fade,
                    ),
                    const SizedBox(height: 8),
                    
                    Row(
                      children: [
                        ...List.generate(5, (i) {
                          return Icon(
                            i < movie.stars.round() ? Icons.star : Icons.star_border,
                            size: 24,
                            color: ratingColor,
                          );
                        }),
                        const SizedBox(width: 8),
                        Text(
                          "${movie.stars}",
                          style: const TextStyle(fontSize: 18, color: lightText),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Icon(Icons.movie_filter, size: 20, color: accentRed),
                      const SizedBox(width: 6),
                      Text(movie.genre,
                          style: const TextStyle(
                              fontSize: 16, color: Colors.white70)),
                      const SizedBox(width: 20), 

                      Icon(Icons.calendar_today, size: 20, color: accentRed),
                      const SizedBox(width: 6),
                      Text("${movie.year}",
                          style: const TextStyle(
                              fontSize: 16, color: Colors.white70)),
                    ],
                  ),
                  
                  const Divider(height: 30, color: Colors.white10),

                  const Text(
                    "Sinopsis",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: lightText,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Container(
                    width: double.infinity, 
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: cardColor,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      movie.description,
                      style: const TextStyle(
                        fontSize: 16, 
                        height: 1.4, 
                        color: lightText,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}