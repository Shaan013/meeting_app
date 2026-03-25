import "dart:io";

import 'package:image_picker/image_picker.dart';

class AppImagePicker {
  // File? file;

  static Future<File?> getImagePicker() async {
    final picker = ImagePicker();
    var image = await picker.pickImage(source: ImageSource.gallery);
    if(image != null){
      return File(image.path);
    }
    return null;
  }
}
