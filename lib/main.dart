import 'package:flutter/material.dart';
import 'package:flutter_card_swiper/flutter_card_swiper.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Movie Layout',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: MovieHomePage(),
    );
  }
}

class MovieHomePage extends StatelessWidget {
  MovieHomePage({super.key});

  // Data dummy film — TANPA SPASI DI AWAL URL (SUDAH DIPERBAIKI)
  final List<Map<String, String>> nowPlaying = [
    {
      'title': 'Deadpool & Wolverine',
      'year': '2024',
      'image': 'https://via.placeholder.com/300x450/1a1a1a/FFFFFF?text=Deadpool+Wolverine'
    },
    {
      'title': 'Dune: Part Two',
      'year': '2024',
      'image': 'https://via.placeholder.com/300x450/2a2a2a/FFFFFF?text=Dune+Part+2'
    },
    {
      'title': 'Inside Out 2',
      'year': '2024',
      'image': 'https://via.placeholder.com/300x450/3a3a3a/FFFFFF?text=Inside+Out+2'
    },
  ];

  final List<Map<String, String>> movies = [
    {
      'title': 'The Batman',
      'year': '2022',
      'image': 'https://via.placeholder.com/150x225/4a4a4a/FFFFFF?text=The+Batman'
    },
    {
      'title': 'Oppenheimer',
      'year': '2023',
      'image': 'https://via.placeholder.com/150x225/5a5a5a/FFFFFF?text=Oppenheimer'
    },
    {
      'title': 'Barbie',
      'year': '2023',
      'image': 'https://via.placeholder.com/150x225/6a6a6a/FFFFFF?text=Barbie'
    },
    {
      'title': 'John Wick 4',
      'year': '2023',
      'image': 'https://via.placeholder.com/150x225/7a7a7a/FFFFFF?text=John+Wick+4'
    },
    {
      'title': 'Mission Impossible',
      'year': '2023',
      'image': 'https://via.placeholder.com/150x225/8a8a8a/FFFFFF?text=Mission+Impossible'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min, // ← PERBAIKAN: HINDARI OVERFLOW
          children: [
            // Header: Now Playing
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                'Now Playing',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),

            // ✅ Ganti CarouselSlider dengan PageView + SmoothPageIndicator
            _buildMovieCarousel(nowPlaying),

            SizedBox(height: 24),

            // Section: Trending
            _buildSectionTitle('trending'),
            _buildCardSwiper(movies),

            SizedBox(height: 24),

            // Section: Popular
            _buildSectionTitle('Popular'),
            _buildCardSwiper(movies),

            SizedBox(height: 24),

            // Section: Top Rated
            _buildSectionTitle('Top Rated'),
            _buildCardSwiper(movies),

            // SizedBox(height: 60), // ← DIHAPUS: PENYEBAB OVERFLOW
          ],
        ),
      ),
    );
  }

  Widget _buildMovieCarousel(List<Map<String, String>> movies) {
    final PageController controller = PageController();

    return Column(
      mainAxisSize: MainAxisSize.min, // tambahan keamanan
      children: [
        SizedBox(
          height: 250,
          child: PageView.builder(
            controller: controller,
            itemCount: movies.length,
            itemBuilder: (context, index) {
              final movie = movies[index];
              return Container(
                margin: EdgeInsets.symmetric(horizontal: 8.0),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16.0),
                  child: _buildNetworkImage(movie['image']!),
                ),
              );
            },
          ),
        ),
        SizedBox(height: 12),
        SmoothPageIndicator(
          controller: controller,
          count: movies.length,
          effect: ExpandingDotsEffect(
            dotColor: Colors.grey[700]!,
            activeDotColor: Colors.white,
            dotHeight: 6,
            dotWidth: 6,
            spacing: 4,
          ),
        ),
      ],
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
    );
  }

  Widget _buildCardSwiper(List<Map<String, String>> movies) {
    return SizedBox(
      height: 190, // ← sedikit dikurangi untuk menghindari overflow
      child: CardSwiper(
        cards: movies.map((movie) {
          return Container(
            margin: EdgeInsets.symmetric(horizontal: 8.0),
            decoration: BoxDecoration(
              color: Colors.grey[900],
              borderRadius: BorderRadius.circular(12.0),
              boxShadow: [
                BoxShadow(
                  color: Colors.black54,
                  blurRadius: 6,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
                  child: _buildNetworkImage(movie['image']!, height: 130),
                ),
                Padding(
                  padding: const EdgeInsets.all(6.0),
                  child: Text(
                    movie['title']!,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                ),
              ],
            ),
          );
        }).toList(),
        duration: const Duration(milliseconds: 200),
        threshold: 50,
        scale: 0.9,
        isLoop: true,
        numberOfCardsDisplayed: 2,
      ),
    );
  }

  Widget _buildNetworkImage(String url, {double? height}) {
    return Image.network(
      url.trim(),
      fit: BoxFit.cover,
      width: double.infinity,
      height: height,
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) return child;
        return Center(child: CircularProgressIndicator(color: Colors.white));
      },
      errorBuilder: (context, error, stackTrace) {
        return Center(
          child: Icon(
            Icons.broken_image,
            color: Colors.grey[700],
            size: height ?? 50,
          ),
        );
      },
    );
  }
}