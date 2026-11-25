import 'package:url_launcher/url_launcher.dart';

Future<void> appeler(String numero) async {
  final uri = Uri(scheme: 'tel', path: numero);
  await launchUrl(uri);
}