import 'dart:convert';
import 'dart:io';

import 'package:get/get_connect/http/src/multipart/multipart_file.dart';

class FileUploadReq {
  final File file;
  final String purpose;

  FileUploadReq({
    required this.file,
    required this.purpose,
  });

  /// Convert to multipart form-data
  Future<Map<String, dynamic>> toFormData() async {
    return {
       'file': await _fileToMultipart(file),
      //'file': 'data:image/jpeg;base64,${base64Encode(await file.readAsBytes())}',
      'purpose': purpose,
    };
  }

  /// Helper for multipart conversion (for GetConnect)
  Future<dynamic> _fileToMultipart(File file) async {
    final fileName = file.path.split('/').last;

    return MultipartFile(
      file,
      filename: fileName,
    );
  }
}