import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:image_picker/image_picker.dart';

void pickFilesManager(
    {bool multiple = false, required void Function({FilePickerResult? result, XFile? imageCamera}) action, required bool galery}) async {
      if (galery) {
        pickFilesGalery(multiple: multiple, action: action);
      } else {
        pickCameraImage(action: action);
      }
    }

void pickFilesGalery(
    {bool multiple = false, required void Function({FilePickerResult? result, XFile? imageCamera}) action}) async {
  FilePickerResult? result;
  try {
    result = await FilePicker.platform.pickFiles(allowMultiple: multiple, type: FileType.any);
  } catch (e) {
    if (kDebugMode) {
      print(e);
    }
  }

  if (result != null) {
    action(result: result);
  }
}

void pickCameraImage({required void Function({FilePickerResult? result, XFile? imageCamera}) action}) async {
  XFile? photo;
  try {
    final ImagePicker picker = ImagePicker();
    photo = await picker.pickImage(source: ImageSource.camera);
  } catch (e) {
    if (kDebugMode) {
      print(e);
    }
  }
  if (photo != null) {
    action(imageCamera: photo);
  }
}
