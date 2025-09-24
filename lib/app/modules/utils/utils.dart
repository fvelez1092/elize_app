import 'package:elize/app/helpers/api_constants.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:image_picker/image_picker.dart';
import 'package:url_launcher/url_launcher.dart';

void pickFilesManager(
    {bool multiple = false,
    bool allDocuments = false,
    required void Function({FilePickerResult? result, XFile? imageCamera})
        action,
    required bool galery}) async {
  if (galery) {
    pickFilesGalery(
        multiple: multiple, action: action, allDocuments: allDocuments);
  } else {
    pickCameraImage(action: action);
  }
}

void pickFilesGalery(
    {bool multiple = false,
    bool allDocuments = false,
    required void Function({FilePickerResult? result, XFile? imageCamera})
        action}) async {
  FilePickerResult? result;
  try {
    result = await FilePicker.platform.pickFiles(
      allowMultiple: multiple,
      // custom media mas docs

      type: allDocuments ? FileType.any : FileType.media,
      // allowedExtensions: [
      //   "png",
      //   "doc",
      //   "docx",
      //   "jpg",
      //   "jpeg",
      //   "xlsx",
      //   "xls",
      //   "ppt",
      //   "pptx"
      // ],
    );
  } catch (e) {
    if (kDebugMode) {
      print(e);
    }
  }

  if (result != null) {
    action(result: result);
  }
}

void pickCameraImage(
    {required void Function({FilePickerResult? result, XFile? imageCamera})
        action}) async {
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

Future<void> launchUrlU(String url) async {
  var uri = Uri.parse('${ApiConfig.filesUrl}/$url');
  if (!await launchUrl(
    uri,
    browserConfiguration: const BrowserConfiguration(showTitle: true),
    mode: LaunchMode.externalApplication,
  )) {
    throw Exception('Could not launch $uri');
  }
}

class EnumValues<T> {
  Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}
