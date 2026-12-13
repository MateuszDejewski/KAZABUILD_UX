/// Debug page to check admin access
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/models/auth_provider.dart';
import 'package:frontend/utils/error_utils.dart';
import 'package:frontend/l10n/l10n.dart';

class AdminAccessDebugPage extends ConsumerWidget {
  const AdminAccessDebugPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(context.l10n.adminAccessDebug),
      ),
      body: authState.when(
        data: (user) {
          if (user == null) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, size: 64, color: Colors.red),
                  const SizedBox(height: 16),
                  Text(
                    context.l10n.noUserLoggedIn,
                    style: theme.textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    context.l10n.pleaseLogInFirst,
                    style: theme.textTheme.bodyMedium,
                  ),
                ],
              ),
            );
          }

          final isAdmin = user.userRole.isAdministrator;

          return Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          context.l10n.userInformation,
                          style: theme.textTheme.titleLarge,
                        ),
                        const SizedBox(height: 16),
                        _buildInfoRow(context.l10n.username, user.username),
                        _buildInfoRow(context.l10n.displayName, user.displayName),
                        _buildInfoRow(context.l10n.email, user.email),
                        _buildInfoRow(context.l10n.userRole, user.userRole.name),
                        _buildInfoRow(context.l10n.roleValue, user.userRole.value.toString()),
                        _buildInfoRow(context.l10n.isAdministrator, isAdmin.toString()),
                        _buildInfoRow(context.l10n.rawJsonRole, context.l10n.checkConsoleLogs),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Card(
                  color: isAdmin ? Colors.green.withValues(alpha: 0.1) : Colors.red.withValues(alpha: 0.1),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              isAdmin ? Icons.check_circle : Icons.cancel,
                              color: isAdmin ? Colors.green : Colors.red,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              isAdmin ? context.l10n.adminAccessGranted : context.l10n.adminAccessDenied,
                              style: theme.textTheme.titleLarge?.copyWith(
                                color: isAdmin ? Colors.green : Colors.red,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                          Text(
                            isAdmin
                                ? context.l10n.youHaveAdministratorPrivilegesAndCanAccessTheAdmin
                                : context.l10n.youDoNotHaveAdministratorPrivilegesRequiredRolesAdministrator(user.userRole.name, user.userRole.value),
                            style: theme.textTheme.bodyMedium,
                          ),
                          if (!isAdmin) ...[
                            const SizedBox(height: 16),
                            Card(
                              color: Colors.blue.withValues(alpha: 0.1),
                              child: Padding(
                                padding: const EdgeInsets.all(12.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      context.l10n.troubleshooting2,
                                      style: theme.textTheme.titleSmall?.copyWith(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Text(context.l10n.step1CheckBrowserConsoleF12ForDetailedLogs),
                                    Text(context.l10n.step2VerifyYourRoleInTheDatabaseIs),
                                    Text(context.l10n.step3TryLoggingOutAndLoggingBackIn),
                                    Text(context.l10n.step4CheckThatBackendIsReturningUserRoleCorrectly),
                                  ],
                                ),
                              ),
                            ),
                          ],
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                if (!isAdmin)
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            context.l10n.requiredRoles,
                            style: theme.textTheme.titleMedium,
                          ),
                          const SizedBox(height: 8),
                          Text(context.l10n.administratorValue6),
                          Text(context.l10n.ownerValue7),
                          const SizedBox(height: 16),
                          Text(
                            context.l10n.yourCurrentRole,
                            style: theme.textTheme.titleMedium,
                          ),
                          const SizedBox(height: 8),
                          Text(context.l10n.value(user.userRole.name.toUpperCase(), user.userRole.value)),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, size: 64, color: Colors.red),
              const SizedBox(height: 16),
              Text(
                context.l10n.errorLoadingUserData,
                style: theme.textTheme.headlineSmall,
              ),
              const SizedBox(height: 8),
              Text(
                getUserFriendlyError(error),
                style: theme.textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              '$label:',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            child: Text(value),
          ),
        ],
      ),
    );
  }
}

