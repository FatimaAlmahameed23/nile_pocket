import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

/// tel: link for the dialer. Keeps only digits and +.
Uri phoneUri(String number) =>
    Uri(scheme: 'tel', path: number.replaceAll(RegExp(r'[^0-9+]'), ''));

/// Opens [uri] in the app that handles it (dialer, WhatsApp, Maps, browser).
/// Shows a message if nothing on the phone can open it.
Future<void> openUri(BuildContext context, Uri uri) async {
  final messenger = ScaffoldMessenger.of(context);
  bool opened;
  try {
    opened = await launchUrl(uri, mode: LaunchMode.externalApplication);
  } on Exception {
    opened = false;
  }
  if (!opened) {
    messenger.showSnackBar(
      const SnackBar(content: Text('No app on this phone can open that.')),
    );
  }
}

Future<void> copyText(
  BuildContext context,
  String text, {
  required String label,
}) async {
  final messenger = ScaffoldMessenger.of(context);
  await Clipboard.setData(ClipboardData(text: text));
  messenger.showSnackBar(SnackBar(content: Text('$label copied')));
}