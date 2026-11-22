import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SupabasePdfService {
  static final _supabase = Supabase.instance.client;

  static Future<String?> uploadPdf(PlatformFile file) async {
    try {
      // Define the path inside the 'pdfs' bucket
      final String filePath = 'uploads/${file.name}';

      // 1. Upload the file to Supabase Storage
      await _supabase.storage
          .from('pdfs')
          .upload(
            filePath, // location on the server to store the object.
            File(file.uri.toFilePath()), // the file contains the data.

            fileOptions: const FileOptions(
              contentType: 'application/pdf',
              upsert: true, // Overwrites the file if it already exists
            ),
          );

      // 2. Get the URL to view/download the uploaded PDF
      // Use getPublicUrl() if your bucket is Public:
      final String publicUrl = _supabase.storage
          .from('pdfs')
          .getPublicUrl(filePath);

      return publicUrl;
    } on StorageException catch (e) {
      print('Supabase Storage Error: ${e.message}');
      return null;
    } catch (e) {
      print('Unexpected Error: $e');
      return null;
    }
  }
}
