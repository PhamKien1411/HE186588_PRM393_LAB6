import 'package:flutter/material.dart';
import 'package:lab6/Models/movie.dart';
import 'package:lab6/Widgets/movieCard.dart';

class GenreScreen extends StatefulWidget {
  const GenreScreen({Key? key}) : super(key: key);

  @override
  State<GenreScreen> createState() => _GenreScreenState();
}

class _GenreScreenState extends State<GenreScreen> {

  final List<Movie> allMovies = Movie.mockMovie;
  //==========================
  String searchQuery = '';
  Set<String> selectedGenres = {};
  String selectedSort = 'A–Z';
  //==========================
  final List<String> availableGenres = ["Action", "Comedy", "Drama", "Sci-Fi"];
  final List<String> sortOptions = ['A–Z', 'Z–A', 'Year', 'Rating'];
  //==========================
  @override
  Widget build(BuildContext context) {
    //Bộ lọc tìm kiếm và thể loại
    List<Movie> visibleMovies = allMovies.where((movie) {
      final matchesSearch = movie.title.toLowerCase().contains(searchQuery.toLowerCase());
      final matchesGenre = selectedGenres.isEmpty ||
          movie.genres.any((g) => selectedGenres.contains(g));
      return matchesSearch && matchesGenre;
    }).toList();

    //Sắp xếp phim
    visibleMovies.sort((a, b) {
      switch (selectedSort) {
        case 'A–Z':
          return a.title.compareTo(b.title);
        case 'Z–A':
          return b.title.compareTo(a.title);
        case 'Year':
          return b.year.compareTo(a.year);
        case 'Rating':
          return b.rating.compareTo(a.rating);
        default:
          return 0;
      }
    });

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Find a Movie",
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),

              // Thanh tìm kiếm
              TextField(
                decoration: InputDecoration(
                  hintText: "Search movie title...",
                  prefixIcon: const Icon(Icons.search),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  filled: true,
                  fillColor: Colors.white,
                ),
                onChanged: (value) {
                  setState(() {
                    searchQuery = value;
                  });
                },
              ),
              const SizedBox(height: 16),


              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      const Text(
                        "Genres",
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                      ),
                      if (selectedGenres.isNotEmpty) ...[
                        const SizedBox(width: 8),

                        CircleAvatar(
                          radius: 12,
                          backgroundColor: Colors.blue,
                          child: Text(
                            selectedGenres.length.toString(),
                            style: const TextStyle(fontSize: 12, color: Colors.white),
                          ),
                        ),
                      ]
                    ],
                  ),
                  if (selectedGenres.isNotEmpty || searchQuery.isNotEmpty)
                    TextButton(
                      onPressed: () {
                        setState(() {
                          selectedGenres.clear();
                          searchQuery = '';
                          selectedSort = 'A–Z';
                        });
                      },
                      child: const Text("Clear filters"),
                    ),
                ],
              ),
              const SizedBox(height: 8),


              Wrap(
                spacing: 8.0,
                runSpacing: 4.0,
                children: availableGenres.map((genre) {
                  final isSelected = selectedGenres.contains(genre);
                  return FilterChip(
                    label: Text(genre),
                    selected: isSelected,
                    onSelected: (selected) {
                      setState(() {
                        if (selected) {
                          selectedGenres.add(genre);
                        } else {
                          selectedGenres.remove(genre);
                        }
                      });
                    },
                  );
                }).toList(),
              ),
              const SizedBox(height: 16),


              Row(
                children: [
                  const Text("Sort by: ", style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(width: 8),
                  DropdownButton<String>(
                    value: selectedSort,
                    items: sortOptions.map((String option) {
                      return DropdownMenuItem<String>(value: option, child: Text(option));
                    }).toList(),
                    onChanged: (newValue) {
                      if (newValue != null) {
                        setState(() {
                          selectedSort = newValue;
                        });
                      }
                    },
                  ),
                ],
              ),
              const SizedBox(height: 16),


              Expanded(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    if (visibleMovies.isEmpty) {
                      return const Center(child: Text("No movies found."));
                    }


                    if (constraints.maxWidth >= 800) {
                      return GridView.builder(
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 16,
                          mainAxisSpacing: 16,
                          childAspectRatio: 2.5,
                        ),
                        itemCount: visibleMovies.length,
                        itemBuilder: (context, index) {
                          return MovieCard(movie: visibleMovies[index]);
                        },
                      );
                    } else {

                      return ListView.builder(
                        itemCount: visibleMovies.length,
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 12.0),
                            child: MovieCard(movie: visibleMovies[index]),
                          );
                        },
                      );
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}