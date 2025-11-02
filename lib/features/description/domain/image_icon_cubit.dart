import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'image_icon_state.dart';

class ImageIconCubit extends Cubit<int> {
  ImageIconCubit() : super(0);

  void setIndex(int index) {
    if (index > 2) {
      emit(0);
    } else if (index < 0) {
      emit(2);
    } else {
      emit(index);
    }
  }
}
