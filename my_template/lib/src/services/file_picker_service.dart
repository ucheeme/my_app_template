// import 'package:file_picker/file_picker.dart';
// import 'package:flutter/services.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:logger/logger.dart';
//
// class FilePickerService {
//   factory FilePickerService() => _filePicker;
//
//   FilePickerService._internal();
//   static final FilePickerService _filePicker = FilePickerService._internal();
//
//   final log = Logger();
//
//   Future<String?> pickFiles(List<String> extensions) async {
//     try {
//       final paths = await FilePicker.platform
//           .pickFiles(allowedExtensions: extensions, type: FileType.custom);
//       return paths?.files.first.path;
//     } on PlatformException catch (e) {
//       log.e('Unsupported operation $e');
//       return null;
//     } catch (e) {
//       log.e(e.toString());
//       return null;
//     }
//   }
//
//   Future<String?> pickImage() async {
//     try {
//       final paths =
//         await ImagePicker().pickImage(source: ImageSource.gallery);
//       return paths?.path;
//     } on PlatformException catch (e) {
//       log.e('Unsupported operation $e');
//       return null;
//     } catch (e) {
//       log.e(e.toString());
//       return null;
//     }
//   }
// }


import 'package:file_picker/file_picker.dart';
export 'package:file_picker/file_picker.dart' show PlatformFile;

class FileService {
  Future<PlatformFile?> pickFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles();

    if (result != null) {
      return result.files.single; // Return the selected file
    }
    return null; // No file selected
  }
}