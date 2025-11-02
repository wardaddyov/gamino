import 'dart:math';

import 'package:bloc/bloc.dart';
import 'package:flutter/animation.dart';
import 'package:meta/meta.dart';

part 'image_state.dart';

class ImageCubit extends Cubit<String> {
  ImageCubit() : super("assets/images/Controller.png");

  void setInitialState(String imagePath) => emit(imagePath);

  Future<void> feedNextImage(String currentImagePath) async {
    var imagePaths = [
      'assets/images/Controller.png',
      'assets/images/Mobile.png',
      'assets/images/TV.png',
      'assets/images/SmartWatch.png'
    ];

    int intValue;

    do {
      intValue = Random().nextInt(4); // Random index within bounds
    } while (imagePaths[intValue] == currentImagePath);

    emit(imagePaths[intValue]); // Emit the selected image path
  }
}
