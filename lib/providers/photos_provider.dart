import 'package:flutter/material.dart';
import 'package:pertemuan8_1/models/photo_model.dart';
import 'package:pertemuan8_1/services/photo_service.dart';

class PhotosProvider extends ChangeNotifier {
  List<PhotoModel> posts = [];

  bool isLoading = false;
  String errorMessage = '';

  Future<void> fetchPhotos() async {
    try {
      isLoading = true;
      notifyListeners();
      posts = await PhotoService.getPhotos();
    } catch (e) {
      errorMessage = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
