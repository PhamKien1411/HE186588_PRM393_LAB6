import 'package:flutter/material.dart';

class Movie {
  final String title;
  final int year;
  final List<String> genres;
  final String posterUrl;
  final double rating;
  Movie({
    required this.title,
    required this.year,
    required this.genres,
    required this.posterUrl,
    required this.rating,
  });
static final List<Movie> mockMovie =[
  Movie(
      title: "Inception",
      year: 2010,
      genres: ["Action", "Sci-Fi"],
      posterUrl: "assets/movie1.jpg",
      rating: 8.8),
  Movie(
      title: "The Dark Knight",
      year: 2008,
      genres: ["Action", "Drama"],
      posterUrl: "assets/movie2.jpg",
      rating: 9.0),
  Movie(
    title: "Superbad",
    year: 2007,
    genres: ["Comedy"],
    posterUrl: "assets/movie3.jpg",
    rating: 7.6,
  ),
  Movie(
    title: "Interstellar",
    year: 2014,
    genres: ["Drama", "Sci-Fi"],
    posterUrl: "assets/movie4.jpg",
    rating: 8.6,
  ),
  Movie(
    title: "The Hangover",
    year: 2009,
    genres: ["Comedy"],
    posterUrl: "assets/movie5.jpg",
    rating: 7.7,
  ),
  Movie(
    title: "Gladiator",
    year: 2000,
    genres: ["Action", "Drama"],
    posterUrl: "assets/movie6.jpg",
    rating: 8.5,
  ),






];

}