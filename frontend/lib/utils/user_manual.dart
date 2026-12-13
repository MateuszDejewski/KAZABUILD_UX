/// Opens the PDF user manual bundled with the web app (`web/manual/`).
library;

import 'package:flutter/widgets.dart';
import 'package:url_launcher/url_launcher.dart';

/// Opens the user manual in a new browser tab, in Polish when the app is in
/// Polish and in English otherwise.
Future<void> openUserManual(BuildContext context) async {
  final isPolish = Localizations.localeOf(context).languageCode == 'pl';
  final file = isPolish ? 'instrukcja_pl.pdf' : 'manual_en.pdf';

  // Resolved against the page address, so it also works when the app is
  // hosted in a subfolder.
  await launchUrl(
    Uri.base.resolve('manual/$file'),
    webOnlyWindowName: '_blank',
  );
}
