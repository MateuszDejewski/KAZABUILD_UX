/// Centralized error handling utility for the application.
///
/// This file provides functions to parse backend error responses and convert
/// them into user-friendly messages that non-technical users can understand.
library;

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:frontend/utils/logger_service.dart';
import 'package:frontend/l10n/l10n.dart';

/// Error severity levels for categorization
enum ErrorSeverity {
  info,
  warning,
  error,
  critical,
}

/// Error categories for better error handling
enum ErrorCategory {
  network,
  authentication,
  authorization,
  validation,
  server,
  unknown,
}

/// A class that represents a standardized application error.
class AppError {
  final String message;
  final String? technicalDetails;
  final int? statusCode;
  final String? errorCode;
  final ErrorSeverity severity;
  final ErrorCategory category;
  final bool isRetryable;
  final String? context;
  final String? action;
  final DateTime timestamp;
  final List<String> suggestions;

  AppError({
    required this.message,
    this.technicalDetails,
    this.statusCode,
    this.errorCode,
    this.severity = ErrorSeverity.error,
    this.category = ErrorCategory.unknown,
    this.isRetryable = false,
    this.context,
    this.action,
    DateTime? timestamp,
    this.suggestions = const [],
  }) : timestamp = timestamp ?? DateTime.now();

  /// Creates an AppError with current timestamp
  factory AppError.create({
    required String message,
    String? technicalDetails,
    int? statusCode,
    String? errorCode,
    ErrorSeverity severity = ErrorSeverity.error,
    ErrorCategory category = ErrorCategory.unknown,
    bool isRetryable = false,
    String? context,
    String? action,
    List<String> suggestions = const [],
  }) {
    return AppError(
      message: message,
      technicalDetails: technicalDetails,
      statusCode: statusCode,
      errorCode: errorCode,
      severity: severity,
      category: category,
      isRetryable: isRetryable,
      context: context,
      action: action,
      timestamp: DateTime.now(),
      suggestions: suggestions,
    );
  }

  bool get isCritical => severity == ErrorSeverity.critical;
  bool get canRetry => isRetryable;

  /// Converts error to analytics map for reporting
  Map<String, dynamic> toAnalyticsMap() {
    return {
      'message': message,
      'errorCode': errorCode,
      'statusCode': statusCode,
      'severity': severity.name,
      'category': category.name,
      'context': context,
      'action': action,
      'timestamp': timestamp.toIso8601String(),
      'isRetryable': isRetryable,
    };
  }

  @override
  String toString() => message;
}

/// Main error handler that converts various error types into user-friendly messages.
class ErrorHandler {
  /// Gets appropriate error message for localhost environment
  static String _getConnectionErrorMessage() {
    return currentL10n.backendServerIsNotRespondingPleaseCheckIfThe;
  }

  static String _getTimeoutErrorMessage() {
    return currentL10n.backendServerIsTakingTooLongToRespondPlease;
  }

  /// Handles DioException (network errors) and returns an AppError.
  static AppError handleDioError(
    DioException error, {
    String? context,
    String? action,
  }) {
    AppError appError;

    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        appError = AppError.create(
          message: _getTimeoutErrorMessage(),
          technicalDetails: 'Network timeout error: ${error.type}',
          severity: ErrorSeverity.warning,
          category: ErrorCategory.network,
          isRetryable: true,
          context: context,
          action: action,
          suggestions: [
            currentL10n.verifyTheBackendServerIsRunning,
            currentL10n.checkIfTheServerPortIsCorrect,
            currentL10n.tryRestartingTheBackendServer,
          ],
        );
        break;

      case DioExceptionType.badResponse:
        appError = _handleBadResponse(error, context: context, action: action);
        break;

      case DioExceptionType.cancel:
        appError = AppError.create(
          message: currentL10n.requestWasCancelled,
          technicalDetails: 'Request cancelled',
          severity: ErrorSeverity.info,
          category: ErrorCategory.network,
          context: context,
          action: action,
        );
        break;

      case DioExceptionType.connectionError:
        appError = AppError.create(
          message: _getConnectionErrorMessage(),
          technicalDetails: 'Connection error: ${error.message}',
          severity: ErrorSeverity.error,
          category: ErrorCategory.network,
          isRetryable: true,
          context: context,
          action: action,
          suggestions: [
            currentL10n.ensureTheBackendServerIsRunning,
            currentL10n.checkTheApiUrlConfiguration,
            currentL10n.verifyTheServerIsAccessible,
          ],
        );
        break;

      case DioExceptionType.badCertificate:
        appError = AppError.create(
          message: currentL10n.securityCertificateErrorPleaseContactSupport,
          technicalDetails: 'SSL certificate error',
          severity: ErrorSeverity.error,
          category: ErrorCategory.network,
          context: context,
          action: action,
        );
        break;

      default:
        appError = AppError.create(
          message: currentL10n.anUnexpectedErrorOccurredPleaseTryAgainLater,
          technicalDetails: error.message ?? 'Unknown error',
          severity: ErrorSeverity.error,
          category: ErrorCategory.unknown,
          context: context,
          action: action,
        );
    }

    // Log the error
    LoggerService.error(
      'API Error: ${appError.message}',
      error,
      StackTrace.current,
    );

    return appError;
  }

  /// Handles bad HTTP responses (4xx, 5xx status codes).
  static AppError _handleBadResponse(
    DioException error, {
    String? context,
    String? action,
  }) {
    final statusCode = error.response?.statusCode;
    final responseData = error.response?.data;

    // Try to extract error message from backend response
    String? backendMessage;
    String? errorCode;
    Map<String, dynamic>? validationErrors;

    if (responseData is Map<String, dynamic>) {
      final message = responseData['message'] as String?;
      backendMessage = message == null ? null : localizeMessage(message);
      errorCode = responseData['code'] as String?;
      
      // Check for validation errors
      if (responseData.containsKey('errors')) {
        final errors = responseData['errors'];
        if (errors is Map<String, dynamic>) {
          validationErrors = errors;
        }
      }
      
      // Handle specific error codes from backend
      if (errorCode == 'UNVERIFIED') {
        return AppError.create(
          message: currentL10n.yourAccountIsNotVerifiedPleaseCheckYourEmail,
          statusCode: statusCode,
          errorCode: errorCode,
          technicalDetails: backendMessage,
          severity: ErrorSeverity.warning,
          category: ErrorCategory.authentication,
          context: context,
          action: action,
          suggestions: [
            currentL10n.checkYourEmailInbox,
            currentL10n.checkSpamFolder,
            currentL10n.requestANewVerificationEmail,
          ],
        );
      }

      if (errorCode == 'EMAIL_EXISTS') {
        return AppError.create(
          message: currentL10n.thisEmailIsAlreadyRegisteredPleaseUseADifferent,
          statusCode: statusCode,
          errorCode: errorCode,
          technicalDetails: backendMessage,
          severity: ErrorSeverity.warning,
          category: ErrorCategory.validation,
          context: context,
          action: action,
        );
      }

      if (errorCode == 'USERNAME_TAKEN') {
        return AppError.create(
          message: currentL10n.thisUsernameIsAlreadyTakenPleaseChooseADifferent,
          statusCode: statusCode,
          errorCode: errorCode,
          technicalDetails: backendMessage,
          severity: ErrorSeverity.warning,
          category: ErrorCategory.validation,
          context: context,
          action: action,
        );
      }

      if (errorCode == 'INVALID_TOKEN' || errorCode == 'TOKEN_EXPIRED') {
        return AppError.create(
          message: currentL10n.yourSessionHasExpiredPleaseLogInAgain,
          statusCode: statusCode,
          errorCode: errorCode,
          technicalDetails: backendMessage,
          severity: ErrorSeverity.warning,
          category: ErrorCategory.authentication,
          isRetryable: true,
          context: context,
          action: action,
        );
      }

      if (errorCode == 'RATE_LIMIT_EXCEEDED') {
        final retryAfter = error.response?.headers.value('Retry-After');
        return AppError.create(
          message: retryAfter != null
              ? currentL10n.tooManyRequestsPleaseWaitSecondsBeforeTryingAgain(retryAfter)
              : currentL10n.tooManyRequestsPleaseWaitAMomentAndTry,
          statusCode: statusCode,
          errorCode: errorCode,
          technicalDetails: backendMessage,
          severity: ErrorSeverity.warning,
          category: ErrorCategory.server,
          isRetryable: true,
          context: context,
          action: action,
        );
      }
    }

    // Handle validation errors
    if (validationErrors != null && validationErrors.isNotEmpty) {
      final firstError = validationErrors.values.first;
      String validationMessage;
      if (firstError is List && firstError.isNotEmpty) {
        validationMessage = firstError.first.toString();
      } else if (firstError is String) {
        validationMessage = firstError;
      } else {
        validationMessage = backendMessage ?? currentL10n.validationErrorPleaseCheckYourInput;
      }

      return AppError.create(
        message: validationMessage,
        statusCode: statusCode,
        errorCode: errorCode ?? 'VALIDATION_ERROR',
        technicalDetails: validationErrors.toString(),
        severity: ErrorSeverity.warning,
        category: ErrorCategory.validation,
        context: context,
        action: action,
        suggestions: [currentL10n.checkAllRequiredFields, currentL10n.verifyInputFormat],
      );
    }

    // Handle status codes
    switch (statusCode) {
      case 400:
        return AppError.create(
          message: backendMessage ?? currentL10n.invalidRequestPleaseCheckYourInputAndTryAgain,
          statusCode: statusCode,
          errorCode: errorCode,
          technicalDetails: responseData.toString(),
          severity: ErrorSeverity.warning,
          category: ErrorCategory.validation,
          context: context,
          action: action,
        );

      case 401:
        return AppError.create(
          message: backendMessage ?? currentL10n.invalidCredentialsPleaseCheckYourEmailUsernameAndPassword,
          statusCode: statusCode,
          errorCode: errorCode,
          technicalDetails: responseData.toString(),
          severity: ErrorSeverity.warning,
          category: ErrorCategory.authentication,
          isRetryable: true,
          context: context,
          action: action,
          suggestions: [currentL10n.checkYourEmailUsername, currentL10n.verifyYourPassword, currentL10n.tryResettingYourPassword],
        );

      case 403:
        return AppError.create(
          message: backendMessage ?? currentL10n.youDoNotHavePermissionToPerformThisAction,
          statusCode: statusCode,
          errorCode: errorCode,
          technicalDetails: responseData.toString(),
          severity: ErrorSeverity.error,
          category: ErrorCategory.authorization,
          context: context,
          action: action,
        );

      case 404:
        return AppError.create(
          message: backendMessage ?? currentL10n.theRequestedResourceWasNotFound,
          statusCode: statusCode,
          errorCode: errorCode,
          technicalDetails: responseData.toString(),
          severity: ErrorSeverity.warning,
          category: ErrorCategory.server,
          context: context,
          action: action,
        );

      case 409:
        return AppError.create(
          message: backendMessage ?? currentL10n.thisInformationIsAlreadyInUsePleaseTryDifferent,
          statusCode: statusCode,
          errorCode: errorCode,
          technicalDetails: responseData.toString(),
          severity: ErrorSeverity.warning,
          category: ErrorCategory.validation,
          context: context,
          action: action,
        );

      case 429:
        final retryAfter = error.response?.headers.value('Retry-After');
        return AppError.create(
          message: retryAfter != null
              ? currentL10n.tooManyRequestsPleaseWaitSecondsBeforeTryingAgain(retryAfter)
              : currentL10n.tooManyRequestsPleaseWaitAMomentAndTry,
          statusCode: statusCode,
          errorCode: errorCode ?? 'RATE_LIMIT',
          technicalDetails: responseData.toString(),
          severity: ErrorSeverity.warning,
          category: ErrorCategory.server,
          isRetryable: true,
          context: context,
          action: action,
        );

      case 500:
      case 502:
      case 503:
      case 504:
        return AppError.create(
          message: backendMessage ?? currentL10n.backendServerErrorPleaseCheckTheServerLogsAnd,
          statusCode: statusCode,
          errorCode: errorCode,
          technicalDetails: responseData.toString(),
          severity: ErrorSeverity.critical,
          category: ErrorCategory.server,
          isRetryable: true,
          context: context,
          action: action,
          suggestions: [
            currentL10n.checkBackendServerLogs,
            currentL10n.verifyDatabaseConnection,
            currentL10n.restartTheBackendServer,
          ],
        );

      default:
        return AppError.create(
          message: backendMessage ?? currentL10n.anErrorOccurredPleaseTryAgain,
          statusCode: statusCode,
          errorCode: errorCode,
          technicalDetails: responseData.toString(),
          severity: ErrorSeverity.error,
          category: _categorizeError(statusCode),
          context: context,
          action: action,
        );
    }
  }

  /// Categorizes error based on status code
  static ErrorCategory _categorizeError(int? statusCode) {
    if (statusCode == null) return ErrorCategory.unknown;
    if (statusCode >= 500) return ErrorCategory.server;
    if (statusCode == 401) return ErrorCategory.authentication;
    if (statusCode == 403) return ErrorCategory.authorization;
    if (statusCode == 400 || statusCode == 422) return ErrorCategory.validation;
    return ErrorCategory.unknown;
  }

  /// Handles generic exceptions.
  static AppError handleGenericError(
    Object error, {
    String? context,
    String? action,
  }) {
    if (error is DioException) {
      return handleDioError(error, context: context, action: action);
    }

    final appError = AppError.create(
      message: currentL10n.anUnexpectedErrorOccurredPleaseTryAgain,
      technicalDetails: error.toString(),
      severity: ErrorSeverity.error,
      category: ErrorCategory.unknown,
      context: context,
      action: action,
    );

    // Log the error
    LoggerService.error(
      'Generic Error: ${appError.message}',
      error,
      StackTrace.current,
    );

    return appError;
  }

  /// Checks if error is a network-related error
  static bool isNetworkError(DioException error) {
    return error.type == DioExceptionType.connectionTimeout ||
           error.type == DioExceptionType.connectionError ||
           error.type == DioExceptionType.receiveTimeout ||
           error.type == DioExceptionType.sendTimeout;
  }

  /// Parses validation errors from response
  static AppError? parseValidationErrors(
    Map<String, dynamic> responseData, {
    String? context,
    String? action,
  }) {
    if (responseData.containsKey('errors')) {
      final errors = responseData['errors'] as Map<String, dynamic>?;
      if (errors != null && errors.isNotEmpty) {
        final firstError = errors.values.first;
        String validationMessage;
        if (firstError is List && firstError.isNotEmpty) {
          validationMessage = firstError.first.toString();
        } else if (firstError is String) {
          validationMessage = firstError;
        } else {
          validationMessage = currentL10n.validationErrorPleaseCheckYourInput;
        }

        return AppError.create(
          message: validationMessage,
          errorCode: 'VALIDATION_ERROR',
          technicalDetails: errors.toString(),
          severity: ErrorSeverity.warning,
          category: ErrorCategory.validation,
          context: context,
          action: action,
          suggestions: [currentL10n.checkAllRequiredFields, currentL10n.verifyInputFormat],
        );
      }
    }
    return null;
  }
}

/// Extension methods for displaying errors to users.
extension ErrorDisplay on AppError {
  /// Shows this error as a SnackBar in the given context.
  void showAsSnackBar(BuildContext context, {VoidCallback? onRetry}) {
    final backgroundColor = _getErrorColor();
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(message),
            if (suggestions.isNotEmpty) ...[
              const SizedBox(height: 8),
              ...suggestions.take(2).map((suggestion) => Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(
                      '• $suggestion',
                      style: const TextStyle(fontSize: 12),
                    ),
                  )),
            ],
          ],
        ),
        backgroundColor: backgroundColor,
        duration: Duration(seconds: isCritical ? 6 : 4),
        action: _buildSnackBarAction(context, onRetry: onRetry),
      ),
    );
  }

  /// Shows this error as a dialog in the given context.
  void showAsDialog(BuildContext context, {VoidCallback? onRetry}) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            Icon(
              _getErrorIcon(),
              color: _getErrorColor(),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                _getErrorTitle(),
                style: TextStyle(color: _getErrorColor()),
              ),
            ),
          ],
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(message),
              if (suggestions.isNotEmpty) ...[
                const SizedBox(height: 16),
                Text(
                  currentL10n.suggestions,
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                ...suggestions.map((suggestion) => Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Text('• $suggestion'),
                    )),
              ],
              if (technicalDetails != null) ...[
                const SizedBox(height: 16),
                ExpansionTile(
                  title: Text(currentL10n.technicalDetails),
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: SelectableText(
                        technicalDetails!,
                        style: const TextStyle(fontSize: 12, fontFamily: 'monospace'),
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
        actions: [
          if (canRetry && onRetry != null)
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                onRetry();
              },
              child: Text(currentL10n.retry),
            ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(currentL10n.ok),
          ),
        ],
      ),
    );
  }

  /// Gets appropriate error color based on severity
  Color _getErrorColor() {
    switch (severity) {
      case ErrorSeverity.info:
        return Colors.blue.shade700;
      case ErrorSeverity.warning:
        return Colors.orange.shade700;
      case ErrorSeverity.error:
        return Colors.red.shade700;
      case ErrorSeverity.critical:
        return Colors.red.shade900;
    }
  }

  /// Gets appropriate error icon based on severity
  IconData _getErrorIcon() {
    switch (severity) {
      case ErrorSeverity.info:
        return Icons.info_outline;
      case ErrorSeverity.warning:
        return Icons.warning_outlined;
      case ErrorSeverity.error:
        return Icons.error_outline;
      case ErrorSeverity.critical:
        return Icons.error;
    }
  }

  /// Gets appropriate error title based on severity
  String _getErrorTitle() {
    switch (severity) {
      case ErrorSeverity.info:
        return currentL10n.information;
      case ErrorSeverity.warning:
        return currentL10n.warning;
      case ErrorSeverity.error:
        return currentL10n.error;
      case ErrorSeverity.critical:
        return currentL10n.criticalError;
    }
  }

  /// Builds SnackBar action widget
  SnackBarAction? _buildSnackBarAction(BuildContext context, {VoidCallback? onRetry}) {
    if (canRetry && onRetry != null) {
      return SnackBarAction(
        label: currentL10n.retry,
        textColor: Colors.white,
        onPressed: onRetry,
      );
    }
    
    if (technicalDetails != null) {
      return SnackBarAction(
        label: currentL10n.details,
        textColor: Colors.white,
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) => AlertDialog(
              title: Text(currentL10n.errorDetails),
              content: SingleChildScrollView(
                child: SelectableText(
                  technicalDetails!,
                  style: const TextStyle(fontFamily: 'monospace'),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text(currentL10n.close),
                ),
              ],
            ),
          );
        },
      );
    }
    
    return null;
  }
}