import 'package:flutter/material.dart';
import 'package:pertemuan8_1/models/photo_model.dart';
import 'package:pertemuan8_1/services/photo_service.dart';

/// PhotoProvider - State Management for Photos
/// Manages the state of photos data including loading status and error handling.
/// Uses Provider package with ChangeNotifier pattern for reactive updates.
class PhotoProvider extends ChangeNotifier{
  List<PhotoModel> photos = [];

  bool isLoading = false;
  String errorMessage = '';

  Future <void> fetchPhotos () async {
    try {
      isLoading = true;
      notifyListeners();
      photos = await PhotoService.getPhotos();

    } catch (e) {
      errorMessage = e.toString();

    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
