import 'dart:ui';

import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';

part 'color_state.dart';

class ColorCubit extends Cubit<Color> {
  ColorCubit() : super(Colors.yellow);

  void setActiveColor(Color color) => emit(color);
}
