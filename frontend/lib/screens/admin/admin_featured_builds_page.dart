/// Admin Featured Builds Page
///
/// Shows builds whose name contains "featured". This avoids extra backend
/// fields and lets admins manage featured builds by renaming them accordingly.
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/constants/app_color.dart';
import '../../models/admin_provider.dart';
import 'admin_base_layout.dart';
import 'package:frontend/l10n/l10n.dart';
import 'package:frontend/utils/error_utils.dart';

class AdminFeaturedBuildsPage extends ConsumerStatefulWidget {
  const AdminFeaturedBuildsPage({super.key});

  @override
  ConsumerState<AdminFeaturedBuildsPage> createState() => _AdminFeaturedBuildsPageState();
}

class _AdminFeaturedBuildsPageState extends ConsumerState<AdminFeaturedBuildsPage> {
  // Stable query params to avoid refetch loops (Riverpod family uses identity)
  static const Map<String, dynamic> _featuredQueryParams = {
    'query': 'feature', // lenient match (name/description/displayName contains)
    'status': ['PUBLISHED'],
    'page': 1,
    'pageLength': 50,
    'orderBy': 'DatabaseEntryAt',
    'sortDirection': 'desc',
  };

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // Always query for builds whose name/description/displayName contains "feature"
    final buildsAsync = ref.watch(adminBuildsProvider(_featuredQueryParams));

    return AdminBaseLayout(
      currentRoute: '/admin/featured-builds',
      pageTitle: context.l10n.featuredBuildsNameContainsFeatured,
      child: buildsAsync.when(
        data: (builds) {
          if (builds.isEmpty) {
            return _buildEmptyState(isDark);
          }

          return ListView.builder(
            padding: const EdgeInsets.all(24),
            itemCount: builds.length,
            itemBuilder: (context, index) {
              final build = builds[index];
              final subtitle = build.description ?? context.l10n.noDescription;
              return Card(
                color: isDark ? AppColorsDark.backgroundSecondary : AppColorsLight.backgroundTertiary,
                child: ListTile(
                  leading: CircleAvatar(child: Text('${index + 1}')),
                  title: Text(build.name ?? context.l10n.unnamedBuild),
                  subtitle: Text(subtitle, maxLines: 2, overflow: TextOverflow.ellipsis),
                  trailing: Text(
                    context.l10n.label(build.status),
                    style: TextStyle(
                      color: isDark ? AppColorsDark.textNeon : AppColorsLight.textNeon,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(
          child: Text(
            context.l10n.failedToLoadFeaturedBuilds(getUserFriendlyError(err)),
            style: TextStyle(
              color: isDark ? AppColorsDark.error : AppColorsLight.error,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState(bool isDark) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.search_off, size: 72),
          const SizedBox(height: 12),
          Text(
            context.l10n.noBuildsWithFeaturedInTheName,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: isDark ? AppColorsDark.textWhite : AppColorsLight.textBlack,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
