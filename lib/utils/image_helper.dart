import 'package:flutter/material.dart';

class ImageHelper {
  /// Returns the appropriate ImageProvider based on the image path
  /// If the path starts with 'assets/', uses AssetImage
  /// Otherwise, uses NetworkImage
  static ImageProvider getImageProvider(String imagePath) {
    if (imagePath.startsWith('assets/')) {
      return AssetImage(imagePath);
    } else {
      return NetworkImage(imagePath);
    }
  }

  /// Checks if the image is a local asset
  static bool isAssetImage(String imagePath) {
    return imagePath.startsWith('assets/');
  }
}
