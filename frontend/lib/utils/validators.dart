/// Input validation utilities that match backend validation rules.
///
/// These validators ensure that user input meets the requirements
/// defined in the backend DTOs before submission.
library;
import 'package:frontend/l10n/l10n.dart';

class Validators {
  /// Validates email format.
  static String? email(String? value) {
    if (value == null || value.trim().isEmpty) {
      return currentL10n.emailIsRequired;
    }

    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );

    if (!emailRegex.hasMatch(value)) {
      return currentL10n.pleaseEnterAValidEmailAddress;
    }

    return null;
  }

  /// Validates username/login (min 8 chars, max 50 chars).
  static String? username(String? value) {
    if (value == null || value.trim().isEmpty) {
      return currentL10n.usernameIsRequired;
    }

    if (value.length < 8) {
      return currentL10n.usernameMustBeAtLeast8CharactersLong;
    }

    if (value.length > 50) {
      return currentL10n.usernameCannotBeLongerThan50Characters;
    }

    return null;
  }

  /// Validates display name (min 8 chars, max 50 chars).
  static String? displayName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return currentL10n.displayNameIsRequired;
    }

    if (value.length < 8) {
      return currentL10n.displayNameMustBeAtLeast8CharactersLong;
    }

    if (value.length > 50) {
      return currentL10n.displayNameCannotBeLongerThan50Characters;
    }

    return null;
  }

  /// Validates password (min 8 chars).
  static String? password(String? value) {
    if (value == null || value.isEmpty) {
      return currentL10n.passwordIsRequired;
    }

    if (value.length < 8) {
      return currentL10n.passwordMustBeAtLeast8CharactersLong;
    }

    return null;
  }

  /// Validates phone number format.
  static String? phoneNumber(String? value) {
    if (value == null || value.trim().isEmpty) {
      return null; // Phone number is optional
    }

    final phoneRegex = RegExp(r'^\+?[\d\s\-\(\)]+$');

    if (!phoneRegex.hasMatch(value)) {
      return currentL10n.pleaseEnterAValidPhoneNumber;
    }

    return null;
  }

  /// Validates description (max 1000 chars).
  static String? description(String? value) {
    if (value == null || value.trim().isEmpty) {
      return null; // Description is optional
    }

    if (value.length > 1000) {
      return currentL10n.descriptionCannotBeLongerThan1000Characters;
    }

    return null;
  }

  /// Validates that a field is not empty.
  static String? required(String? value, String fieldName) {
    if (value == null || value.trim().isEmpty) {
      return currentL10n.isRequired(fieldName);
    }
    return null;
  }

  /// Validates minimum length.
  static String? minLength(String? value, int min, String fieldName) {
    if (value == null || value.isEmpty) {
      return null;
    }

    if (value.length < min) {
      return currentL10n.mustBeAtLeastCharactersLong(fieldName, min);
    }

    return null;
  }

  /// Validates maximum length.
  static String? maxLength(String? value, int max, String fieldName) {
    if (value == null || value.isEmpty) {
      return null;
    }

    if (value.length > max) {
      return currentL10n.cannotBeLongerThanCharacters(fieldName, max);
    }

    return null;
  }

  /// Validates password confirmation match.
  static String? confirmPassword(String? value, String password) {
    if (value == null || value.isEmpty) {
      return currentL10n.pleaseConfirmYourPassword;
    }

    if (value != password) {
      return currentL10n.passwordsDoNotMatch;
    }

    return null;
  }
}
