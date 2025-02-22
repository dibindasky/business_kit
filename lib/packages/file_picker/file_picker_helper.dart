import 'dart:io';
import 'package:bizkit/utils/snackbar/flutter_toast.dart';
import 'package:file_picker/file_picker.dart';
import 'package:path/path.dart' as path;
// import 'package:image_compress/image_compress.dart';

class FilePickerHelper {
  static Future<List<PlatformFile>> pickFilesUnder1MB(
      {List<String>? allowedExtensions, FileType? fileType}) async {
    final result = await FilePicker.platform.pickFiles(
      allowedExtensions: allowedExtensions,
      type: allowedExtensions != null
          ? FileType.custom
          : fileType ?? FileType.any,
      allowMultiple: true,
      withData: true,
      withReadStream: true,
    );

    if (result == null) return [];

    int len = result.files.length;

    final data = result.files
        .where((file) => file.size <= 1 * 1024 * 1024) // 1 MB limit
        // .map((file) => File(file.path!))
        .toList();

    if (len > data.length) {
      showCustomToast(message: 'Files under 1 Mb can only be uploaded');
    }

    return data;
  }

  // // Method to pick and compress files under 1 MB
  // Future<List<File>> pickAndCompressFiles() async {
  //   final result = await FilePicker.platform.pickFiles(
  //     allowedExtensions: ['jpg', 'pdf'],
  //     type: FileType.custom,
  //     allowMultiple: true,
  //   );

  //   if (result == null) return [];

  //   List<File> validFiles = [];

  //   for (var pickedFile in result.files) {
  //     File? compressedFile = await _compressFile(File(pickedFile.path!));

  //     if (compressedFile != null) {
  //       validFiles.add(compressedFile);
  //     }
  //   }

  //   return validFiles;
  // }

  // // Compress file to under 1 MB
  // Future<File?> _compressFile(File file) async {
  //   final fileSizeInBytes = await file.length();

  //   // If file is already under 1 MB, return as is
  //   if (fileSizeInBytes < 1024 * 1024) {
  //     return file;
  //   }

  //   // For images, use image compression
  //   if (['jpg', 'jpeg', 'png'].contains(path.extension(file.path).toLowerCase())) {
  //     return await compressImage(file, quality: 50);
  //   }

  //   // For PDFs, you might need a different compression strategy
  //   // This is a placeholder - actual PDF compression requires specialized libraries
  //   return null;
  // }

  // // Image compression method (requires image_compress package)
  // Future<File?> compressImage(File file, {int quality = 50}) async {
  //   try {
  //     // final compressedFile = await ImageCompress.compressFile(
  //     //   file.path,
  //     //   quality: quality,
  //     //   minWidth: 800,
  //     //   minHeight: 600,
  //     // );
  //     // return compressedFile;
  //   } catch (e) {
  //     print('Compression failed: $e');
  //     return null;
  //   }
  // }
}
