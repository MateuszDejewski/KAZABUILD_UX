/// Utility functions for handling and displaying user-friendly error messages
library;

import 'package:dio/dio.dart';
import 'package:frontend/l10n/l10n.dart';

/// Converts technical error messages to user-friendly messages
/// 
/// This function hides technical details and provides simplified,
/// user-readable error messages. It handles DioException specifically
/// for better connection error detection.
String getUserFriendlyError(dynamic error) {
  if (error == null) {
    return currentL10n.anUnexpectedErrorOccurredPleaseTryAgain;
  }

  // Messages we know have their own translation
  final knownMessage = currentL10n.knownMessage(error.toString());
  if (knownMessage != null) return knownMessage;

  // Handle DioException specifically for connection errors
  if (error is DioException) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return currentL10n.theInternalServersAreExperiencingIssuesPleaseTryTo;
      
      case DioExceptionType.badResponse:
        final statusCode = error.response?.statusCode;
        if (statusCode == 401 || statusCode == 403) {
          return currentL10n.youDoNotHavePermissionToPerformThisAction;
        } else if (statusCode == 404) {
          return currentL10n.theRequestedItemCouldNotBeFound;
        } else if (statusCode == 400) {
          return currentL10n.invalidRequestPleaseCheckYourInputAndTryAgain;
        } else if (statusCode != null && statusCode >= 500) {
          return currentL10n.theServerEncounteredAnErrorPleaseTryAgainLater;
        }
        return currentL10n.anErrorOccurredPleaseTryAgain;
      
      case DioExceptionType.cancel:
        return currentL10n.theRequestWasCancelled;
      
      case DioExceptionType.connectionError:
      case DioExceptionType.unknown:
        // Check if it's a connection-related error
        final errorMessage = error.message?.toLowerCase() ?? '';
        if (errorMessage.contains('socketexception') ||
            errorMessage.contains('connection') ||
            errorMessage.contains('network') ||
            errorMessage.contains('failed host lookup') ||
            errorMessage.contains('no internet') ||
            errorMessage.contains('network is unreachable')) {
          return currentL10n.theInternalServersAreExperiencingIssuesPleaseTryTo;
        }
        return currentL10n.anErrorOccurredPleaseTryAgain;
      
      default:
        return currentL10n.anErrorOccurredPleaseTryAgain;
    }
  }

  final errorString = error.toString().toLowerCase();

  // Network/Connection errors
  if (errorString.contains('socketexception') ||
      errorString.contains('connection') ||
      errorString.contains('network') ||
      errorString.contains('timeout') ||
      errorString.contains('failed host lookup') ||
      errorString.contains('no internet') ||
      errorString.contains('network is unreachable')) {
    return currentL10n.theInternalServersAreExperiencingIssuesPleaseTryTo;
  }

  // Authentication errors
  if (errorString.contains('unauthorized') ||
      errorString.contains('401') ||
      errorString.contains('forbidden') ||
      errorString.contains('403')) {
    return currentL10n.youDoNotHavePermissionToPerformThisAction;
  }

  // Not found errors
  if (errorString.contains('not found') ||
      errorString.contains('404')) {
    return currentL10n.theRequestedItemCouldNotBeFound;
  }

  // Server errors
  if (errorString.contains('500') ||
      errorString.contains('502') ||
      errorString.contains('503') ||
      errorString.contains('internal server error')) {
    return currentL10n.theServerEncounteredAnErrorPleaseTryAgainLater;
  }

  // Validation errors
  if (errorString.contains('validation') ||
      errorString.contains('invalid') ||
      errorString.contains('required')) {
    return currentL10n.pleaseCheckYourInputAndTryAgain;
  }

  // Bad request errors
  if (errorString.contains('400') ||
      errorString.contains('bad request')) {
    return currentL10n.invalidRequestPleaseCheckYourInputAndTryAgain;
  }

  // Generic error - don't show technical details
  return currentL10n.anErrorOccurredPleaseTryAgain;
}

/// Gets a simplified error message for specific operations
String getOperationError(String operation) {
  return 'Failed to $operation. Please try again.';
}

