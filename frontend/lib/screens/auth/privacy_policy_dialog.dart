/// This file defines a dialog widget that displays a summary of the privacy
/// policy and terms of service.
///
/// It is designed to be shown during the user registration process to obtain
/// consent before an account is created. The dialog is intentionally kept
/// simple, providing a brief overview and actions to accept or reject the terms.
library;

import 'package:flutter/material.dart';
import 'package:frontend/l10n/l10n.dart';

/// A modal dialog that presents a concise overview of the application's
/// privacy policy and terms.
///
/// It features a title, scrollable content explaining data usage, and two
/// action buttons: 'Reject' and 'Accept'.
class PrivacyPolicyDialog extends StatelessWidget {
  const PrivacyPolicyDialog({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    /// The base widget for the dialog, providing standard Material Design styling.
    return AlertDialog(
      /// Customizing the dialog's appearance to match the app's theme.
      backgroundColor: theme.colorScheme.surface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),

      /// The main title of the dialog.
      title: Text(context.l10n.privacyAndTerms),

      /// The body of the dialog, containing the policy text.
      /// Wrapped in a [SingleChildScrollView] to prevent overflow on smaller screens.
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Section explaining the purpose of data collection.
            Text(
              context.l10n.toProvideYouWithTheBestExperienceWeUse,
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),

            /// A bulleted list outlining specific uses of user data.
            Text(context.l10n.saveYourPcBuildsAndPersonalPreferences),
            Text(context.l10n.personalizeContentAndSuggestions),
            Text(context.l10n.ensureTheSecurityOfOurPlatform),
            SizedBox(height: 16),

            /// A paragraph explaining the use of cookies and requesting user consent.
            /// It also mentions that a full policy is available elsewhere.
            Text(
              context.l10n.weAlsoUseCookiesAndSimilarTechnologiesToHelp,
            ),
          ],
        ),
      ),

      /// A list of widgets to display at the bottom of the dialog.
      actions: <Widget>[
        /// A button for the user to reject the terms.
        TextButton(
          child: Text(context.l10n.reject),
          onPressed: () {
            // Closes the dialog and returns `false`.
            Navigator.of(context).pop(false);
          },
        ),

        /// A primary button for the user to accept the terms.
        ElevatedButton(
          child: Text(context.l10n.accept),
          onPressed: () {
            // Closes the dialog and returns `true`.
            Navigator.of(context).pop(true);
          },
        ),
      ],
    );
  }
}
