/// Component Compatibility Test Page
///
/// Test page for ComponentCompatibility API endpoints.
/// This page allows testing all CRUD operations for component compatibilities.
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/models/component_compatibility_provider.dart';
import 'package:frontend/widgets/navigation_bar.dart';
import 'package:frontend/l10n/l10n.dart';
import 'package:frontend/utils/error_utils.dart';

class AdminComponentCompatibilityTestPage extends ConsumerStatefulWidget {
  const AdminComponentCompatibilityTestPage({super.key});

  @override
  ConsumerState<AdminComponentCompatibilityTestPage> createState() => _AdminComponentCompatibilityTestPageState();
}

class _AdminComponentCompatibilityTestPageState extends ConsumerState<AdminComponentCompatibilityTestPage> {
  final _componentIdController = TextEditingController();
  final _compatibleComponentIdController = TextEditingController();
  final _compatibilityIdController = TextEditingController();
  final _noteController = TextEditingController();
  final _searchQueryController = TextEditingController();
  
  String _statusMessage = '';
  Color _statusColor = Colors.grey;
  bool _isLoading = false;

  @override
  void dispose() {
    _componentIdController.dispose();
    _compatibleComponentIdController.dispose();
    _compatibilityIdController.dispose();
    _noteController.dispose();
    _searchQueryController.dispose();
    super.dispose();
  }

  void _showStatus(String message, Color color) {
    setState(() {
      _statusMessage = message;
      _statusColor = color;
    });
  }

  Future<void> _testCreateCompatibility() async {
    if (_componentIdController.text.isEmpty || _compatibleComponentIdController.text.isEmpty) {
      _showStatus(context.l10n.pleaseEnterBothComponentIDs, Colors.red);
      return;
    }

    setState(() => _isLoading = true);
    try {
      final service = ref.read(componentCompatibilityServiceProvider);
      final id = await service.createComponentCompatibility(
        componentId: _componentIdController.text.trim(),
        compatibleComponentId: _compatibleComponentIdController.text.trim(),
      );
      _showStatus(currentL10n.createdSuccessfullyId(id), Colors.green);
      _componentIdController.clear();
      _compatibleComponentIdController.clear();
    } catch (e) {
      _showStatus(currentL10n.error2(getUserFriendlyError(e)), Colors.red);
    } finally {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _testGetCompatibility() async {
    if (_compatibilityIdController.text.isEmpty) {
      _showStatus(context.l10n.pleaseEnterCompatibilityId, Colors.red);
      return;
    }

    setState(() => _isLoading = true);
    try {
      final compatibility = await ref.read(componentCompatibilityProvider(_compatibilityIdController.text.trim()).future);
      _showStatus(
        currentL10n.foundComponent(compatibility.componentId, compatibility.compatibleComponentId),
        Colors.green,
      );
    } catch (e) {
      _showStatus(currentL10n.error2(getUserFriendlyError(e)), Colors.red);
    } finally {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _testGetAllCompatibilities() async {
    setState(() => _isLoading = true);
    try {
      final compatibilities = await ref.read(componentCompatibilitiesProvider({
        'paging': false,
        if (_searchQueryController.text.isNotEmpty) 'query': _searchQueryController.text.trim(),
      }).future);
      
      _showStatus(currentL10n.foundCompatibilities(compatibilities.length), Colors.green);
    } catch (e) {
      _showStatus(currentL10n.error2(getUserFriendlyError(e)), Colors.red);
    } finally {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _testGetByComponentId() async {
    if (_componentIdController.text.isEmpty) {
      _showStatus(context.l10n.pleaseEnterComponentId, Colors.red);
      return;
    }

    setState(() => _isLoading = true);
    try {
      final compatibleIds = await ref.read(compatibleComponentIdsProvider(_componentIdController.text.trim()).future);
      _showStatus(currentL10n.foundCompatibleComponents(compatibleIds.length), Colors.green);
    } catch (e) {
      _showStatus(currentL10n.error2(getUserFriendlyError(e)), Colors.red);
    } finally {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _testCheckCompatibility() async {
    if (_componentIdController.text.isEmpty || _compatibleComponentIdController.text.isEmpty) {
      _showStatus(context.l10n.pleaseEnterBothComponentIDs, Colors.red);
      return;
    }

    setState(() => _isLoading = true);
    try {
      final isCompatible = await ref.read(componentsCompatibilityCheckProvider({
        'componentId1': _componentIdController.text.trim(),
        'componentId2': _compatibleComponentIdController.text.trim(),
      }).future);
      
      _showStatus(
        isCompatible ? currentL10n.componentsAreCompatible : currentL10n.componentsAreNotCompatible,
        isCompatible ? Colors.green : Colors.orange,
      );
    } catch (e) {
      _showStatus(currentL10n.error2(getUserFriendlyError(e)), Colors.red);
    } finally {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _testUpdateCompatibility() async {
    if (_compatibilityIdController.text.isEmpty) {
      _showStatus(context.l10n.pleaseEnterCompatibilityId, Colors.red);
      return;
    }

    setState(() => _isLoading = true);
    try {
      final service = ref.read(componentCompatibilityServiceProvider);
      await service.updateComponentCompatibility(
        _compatibilityIdController.text.trim(),
        note: _noteController.text.trim().isEmpty ? null : _noteController.text.trim(),
      );
      _showStatus(currentL10n.updatedSuccessfully, Colors.green);
      _noteController.clear();
    } catch (e) {
      _showStatus(currentL10n.error2(getUserFriendlyError(e)), Colors.red);
    } finally {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _testDeleteCompatibility() async {
    if (_compatibilityIdController.text.isEmpty) {
      _showStatus(context.l10n.pleaseEnterCompatibilityId, Colors.red);
      return;
    }

    setState(() => _isLoading = true);
    try {
      final service = ref.read(componentCompatibilityServiceProvider);
      await service.deleteComponentCompatibility(_compatibilityIdController.text.trim());
      _showStatus(currentL10n.deletedSuccessfully, Colors.green);
      _compatibilityIdController.clear();
    } catch (e) {
      _showStatus(currentL10n.error2(getUserFriendlyError(e)), Colors.red);
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      body: Column(
        children: [
          CustomNavigationBar(scaffoldKey: GlobalKey<ScaffoldState>()),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.l10n.componentCompatibilityApiTest,
                    style: theme.textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    context.l10n.testAllComponentCompatibilityApiEndpoints,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 24),
                  
                  // Status Message
                  if (_statusMessage.isNotEmpty)
                    Container(
                      padding: const EdgeInsets.all(12),
                      margin: const EdgeInsets.only(bottom: 16),
                      decoration: BoxDecoration(
                        color: _statusColor.withValues(alpha: 0.1),
                        border: Border.all(color: _statusColor),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.info_outline, color: _statusColor),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              _statusMessage,
                              style: TextStyle(color: _statusColor),
                            ),
                          ),
                        ],
                      ),
                    ),
                  
                  // CREATE Section
                  _buildSection(
                    theme,
                    context.l10n.step1CreateCompatibilityAdminOnly,
                    [
                      TextField(
                        controller: _componentIdController,
                        decoration: InputDecoration(
                          labelText: context.l10n.componentId,
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: _compatibleComponentIdController,
                        decoration: InputDecoration(
                          labelText: context.l10n.compatibleComponentId,
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 12),
                      ElevatedButton(
                        onPressed: _isLoading ? null : _testCreateCompatibility,
                        child: Text(context.l10n.createCompatibility),
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 24),
                  
                  // GET Single Section
                  _buildSection(
                    theme,
                    context.l10n.step2GetSingleCompatibility,
                    [
                      TextField(
                        controller: _compatibilityIdController,
                        decoration: InputDecoration(
                          labelText: context.l10n.compatibilityId,
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 12),
                      ElevatedButton(
                        onPressed: _isLoading ? null : _testGetCompatibility,
                        child: Text(context.l10n.getCompatibility),
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 24),
                  
                  // GET All Section
                  _buildSection(
                    theme,
                    context.l10n.step3GetAllCompatibilities,
                    [
                      TextField(
                        controller: _searchQueryController,
                        decoration: InputDecoration(
                          labelText: context.l10n.searchQueryOptional,
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 12),
                      ElevatedButton(
                        onPressed: _isLoading ? null : _testGetAllCompatibilities,
                        child: Text(context.l10n.getAllCompatibilities),
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 24),
                  
                  // GET Compatible Components Section
                  _buildSection(
                    theme,
                    context.l10n.step4GetCompatibleComponentsForComponent,
                    [
                      TextField(
                        controller: _componentIdController,
                        decoration: InputDecoration(
                          labelText: context.l10n.componentId,
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 12),
                      ElevatedButton(
                        onPressed: _isLoading ? null : _testGetByComponentId,
                        child: Text(context.l10n.getCompatibleComponents),
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 24),
                  
                  // CHECK Compatibility Section
                  _buildSection(
                    theme,
                    context.l10n.step5CheckIfComponentsAreCompatible,
                    [
                      TextField(
                        controller: _componentIdController,
                        decoration: InputDecoration(
                          labelText: context.l10n.componentId1,
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: _compatibleComponentIdController,
                        decoration: InputDecoration(
                          labelText: context.l10n.componentId2,
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 12),
                      ElevatedButton(
                        onPressed: _isLoading ? null : _testCheckCompatibility,
                        child: Text(context.l10n.checkCompatibility),
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 24),
                  
                  // UPDATE Section
                  _buildSection(
                    theme,
                    context.l10n.step6UpdateCompatibilityNoteAdminOnly,
                    [
                      TextField(
                        controller: _compatibilityIdController,
                        decoration: InputDecoration(
                          labelText: context.l10n.compatibilityId,
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: _noteController,
                        decoration: InputDecoration(
                          labelText: context.l10n.noteOptional,
                          border: OutlineInputBorder(),
                        ),
                        maxLines: 3,
                      ),
                      const SizedBox(height: 12),
                      ElevatedButton(
                        onPressed: _isLoading ? null : _testUpdateCompatibility,
                        child: Text(context.l10n.updateCompatibility),
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 24),
                  
                  // DELETE Section
                  _buildSection(
                    theme,
                    context.l10n.step7DeleteCompatibilityAdminOnly,
                    [
                      TextField(
                        controller: _compatibilityIdController,
                        decoration: InputDecoration(
                          labelText: context.l10n.compatibilityId,
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 12),
                      ElevatedButton(
                        onPressed: _isLoading ? null : _testDeleteCompatibility,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                          foregroundColor: Colors.white,
                        ),
                        child: Text(context.l10n.deleteCompatibility),
                      ),
                    ],
                  ),
                  
                  if (_isLoading)
                    const Padding(
                      padding: EdgeInsets.all(16.0),
                      child: CircularProgressIndicator(),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSection(ThemeData theme, String title, List<Widget> children) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: theme.colorScheme.outline.withValues(alpha: 0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          ...children,
        ],
      ),
    );
  }
}

