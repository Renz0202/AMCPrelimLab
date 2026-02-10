import 'dart:typed_data';

class LocalImageAnalyzer {
  // Safe fallback: local ML Kit implementation caused compatibility issues
  // in this environment. To avoid build errors, return null here so the
  // cloud Vision path is used. Replace with ML Kit code on platforms
  // where it's supported and after verifying the package API version.
  static Future<String?> analyzeImage(Uint8List bytes) async {
    return null;
  }
}
