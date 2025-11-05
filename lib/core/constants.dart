import 'package:flutter/material.dart';

/// 🌐 API Configuration
class ApiConstants {
  static const String baseUrl = "https://api.themoviedb.org/3";
  static const String imageBaseUrl = "https://image.tmdb.org/t/p/w500";
  static const String apiKey = "f4173190c68af4a83e5004fa62f37f4f"; // 🔒 Replace with your key
}

/// 🎨 App Colors
class AppColors {
  static const Color primary = Colors.redAccent;
  static const Color secondary = Colors.red;
  static const Color backgroundDark = Colors.black;
  static const Color backgroundLight = Colors.white;
  static const Color textLight = Colors.white;
  static const Color textDark = Colors.black;
}

/// 🗂 App Strings
class AppStrings {
  static const String appName = "MovieApp";
  static const String trending = "Trending Movies";
  static const String nowPlaying = "Now Playing";
  static const String bookmarks = "Bookmarks";
  static const String search = "Search";
  static const String overview = "Overview";
  static const String addToBookmarks = "Add to Bookmarks";
  static const String removeFromBookmarks = "Remove from Bookmarks";
}

/// 🔤 Common Padding and Radius
class AppDimensions {
  static const double padding = 16.0;
  static const double cornerRadius = 12.0;
}

/// 🧩 Helper Utilities
class AppUtils {
  /// Returns a full image URL for the movie poster
  static String getPosterUrl(String? posterPath) {
    if (posterPath == null || posterPath.isEmpty) {
      return "https://via.placeholder.com/150";
    }
    return "${ApiConstants.imageBaseUrl}$posterPath";
  }
}
