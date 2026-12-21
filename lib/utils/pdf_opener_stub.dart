import 'package:url_launcher/url_launcher.dart';

Future<bool> openBundledResumePdf() async {
  final uri = Uri.base.resolve('Ameenul_Hasan_Resume.pdf');
  return launchUrl(uri, webOnlyWindowName: '_blank');
}
