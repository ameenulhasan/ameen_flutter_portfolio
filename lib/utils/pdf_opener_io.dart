import 'dart:io';

import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

const MethodChannel _pdfChannel = MethodChannel('ameen_portfolio/pdf_opener');

Future<bool> openBundledResumePdf() async {
  final data = await rootBundle.load('assets/Ameenul_Hasan_Resume.pdf');
  final bytes = data.buffer.asUint8List();

  if (Platform.isAndroid) {
    try {
      final opened = await _pdfChannel.invokeMethod<bool>('openPdf', {
        'fileName': 'Ameenul_Hasan_Resume.pdf',
        'bytes': bytes,
      });
      return opened ?? false;
    } on PlatformException {
      return false;
    }
  }

  final sep = Platform.pathSeparator;
  final target = File('${Directory.systemTemp.path}${sep}Ameenul_Hasan_Resume.pdf');
  await target.writeAsBytes(bytes, flush: true);
  try {
    return await launchUrl(
      Uri.file(target.path),
      mode: LaunchMode.externalApplication,
    );
  } on MissingPluginException {
    return false;
  } on PlatformException {
    return false;
  }
}
