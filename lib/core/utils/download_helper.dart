import 'dart:html' as html;
import 'package:flutter/services.dart';

class DownloadHelper {
  static Future<void> downloadResume() async {
    final bytes = await rootBundle.load('assets/jahanvi_resume.pdf');
    final blob = html.Blob([bytes.buffer.asUint8List()]);
    final url = html.Url.createObjectUrlFromBlob(blob);
    final anchor = html.AnchorElement(href: url)
      ..setAttribute('download', 'Jahanvi_Resume.pdf')
      ..click();
    html.Url.revokeObjectUrl(url);
  }
}
