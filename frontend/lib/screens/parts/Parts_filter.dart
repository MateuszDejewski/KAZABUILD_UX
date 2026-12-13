part of 'part_picker_page.dart';

/// The main filter panel widget that dynamically builds filter options
/// based on the component type.
class DynamicFilterPanel extends ConsumerWidget {
  final ComponentType componentType;

  const DynamicFilterPanel({super.key, required this.componentType});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final filtersAsync = ref.watch(availableFiltersProvider(componentType));
    final activeFilters = ref.watch(activeFiltersProvider(componentType));
    final notifier = ref.read(activeFiltersProvider(componentType).notifier);

    return filtersAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (err, stack) => Center(
        child: Text(
          'Error loading filters',
          style: TextStyle(color: Theme.of(context).colorScheme.error),
        ),
      ),
      data: (filters) {
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Iterate through filter definitions and render corresponding widgets
            ...filters.map((filter) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 24.0),
                child: _buildFilterWidget(
                  context,
                  filter,
                  activeFilters[filter.key],
                  (value) => notifier.setFilter(filter.key, value),
                ),
              );
            }),
          ],
        );
      },
    );
  }

  Widget _buildFilterWidget(
    BuildContext context,
    FilterDefinition filter,
    dynamic currentValue,
    Function(dynamic) onChanged,
  ) {
    switch (filter.type) {
      case FilterInputType.text:
        return _DynamicTextFilter(
          filter: filter,
          value: currentValue as String?,
          onChanged: onChanged,
        );
      case FilterInputType.select:
        return _DynamicSelectFilter(
          filter: filter,
          value: currentValue,
          onChanged: onChanged,
        );
      case FilterInputType.range:
        return _DynamicRangeFilter(
          filter: filter,
          value: currentValue as RangeValues?,
          onChanged: onChanged,
        );
      case FilterInputType.boolean:
        return _DynamicBooleanFilter(
          filter: filter,
          value: currentValue as bool?,
          onChanged: onChanged,
          context: context,
        );
    }
  }
}

class _DynamicTextFilter extends StatelessWidget {
  final FilterDefinition filter;
  final String? value;
  final ValueChanged<String?> onChanged;

  const _DynamicTextFilter({
    super.key,
    required this.filter,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          filter.label,
          style: const TextStyle(fontWeight: FontWeight.bold),
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 8),
        TextFormField(
          initialValue: value,
          decoration: InputDecoration(
            hintText: 'Enter ${filter.label}...',
            hintStyle: TextStyle(color: Colors.grey.shade600),
            filled: true,
            fillColor: const Color(0xFF13131F),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.white.withOpacity(0.1)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.white.withOpacity(0.1)),
            ),
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
          ),
          onChanged: (val) => onChanged(val.isEmpty ? null : val),
        ),
      ],
    );
  }
}

class _DynamicSelectFilter extends StatefulWidget {
  final FilterDefinition filter;
  final dynamic value;
  final ValueChanged<dynamic> onChanged;

  const _DynamicSelectFilter({
    super.key,
    required this.filter,
    required this.value,
    required this.onChanged,
  });

  @override
  State<_DynamicSelectFilter> createState() => _DynamicSelectFilterState();
}

class _DynamicSelectFilterState extends State<_DynamicSelectFilter> {
  late TextEditingController _searchController;
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
    _searchController.addListener(() {
      setState(() {
        _searchQuery = _searchController.text.toLowerCase();
      });
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Determine if we're in multi-select mode (value is List) or single-select
    final selectedValues =
        widget.value is List ? List<String>.from(widget.value as List) : <String>[];

    // If no options, show disabled text
    if (widget.filter.options == null || widget.filter.options!.isEmpty) {
      return ListTile(
        title: Text(
          widget.filter.label,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: const Text(
          'No options available',
          style: TextStyle(color: Colors.grey),
        ),
        dense: true,
        contentPadding: EdgeInsets.zero,
      );
    }

    // Filter options based on search query
    final filteredOptions = widget.filter.options!.where((option) {
      return option.toString().toLowerCase().contains(_searchQuery);
    }).toList();

    return ExpansionTile(
      title: Text(
        widget.filter.label,
        style: const TextStyle(fontWeight: FontWeight.bold),
        overflow: TextOverflow.ellipsis,
      ),
      subtitle: selectedValues.isNotEmpty
          ? Text(
              '${selectedValues.length} selected',
              style: TextStyle(
                fontSize: 12,
                color: Theme.of(context).colorScheme.primary,
              ),
              overflow: TextOverflow.ellipsis,
            )
          : null,
      tilePadding: EdgeInsets.zero,
      children: [
        Container(
          constraints: const BoxConstraints(maxHeight: 250),
          decoration: BoxDecoration(
            color: const Color(0xFF13131F),
            border: Border.all(color: Colors.white.withOpacity(0.1)),
            borderRadius: BorderRadius.circular(4),
          ),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    hintText: 'Search ${widget.filter.label}...',
                    hintStyle: TextStyle(color: Colors.grey.shade600, fontSize: 13),
                    prefixIcon: Icon(Icons.search, size: 18, color: Colors.grey.shade600),
                    filled: true,
                    fillColor: Colors.white.withOpacity(0.05),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(4),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: const EdgeInsets.symmetric(vertical: 0, horizontal: 8),
                    isDense: true,
                  ),
                  style: const TextStyle(fontSize: 13),
                ),
              ),
              Flexible(
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: filteredOptions.length,
                  itemBuilder: (context, index) {
                    final option = filteredOptions[index].toString();
                    final isSelected = selectedValues.contains(option);
                    return CheckboxListTile(
                      title: Text(
                        option,
                        style: const TextStyle(fontSize: 13),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 2,
                      ),
                      value: isSelected,
                      dense: true,
                      contentPadding: const EdgeInsets.symmetric(horizontal: 8),
                      onChanged: (bool? selected) {
                        final newValues = List<String>.from(selectedValues);
                        if (selected == true) {
                          newValues.add(option);
                        } else {
                          newValues.remove(option);
                        }
                        widget.onChanged(newValues.isEmpty ? null : newValues);
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _DynamicRangeFilter extends StatefulWidget {
  final FilterDefinition filter;
  final RangeValues? value;
  final ValueChanged<RangeValues?> onChanged;

  const _DynamicRangeFilter({
    super.key,
    required this.filter,
    required this.value,
    required this.onChanged,
  });

  @override
  State<_DynamicRangeFilter> createState() => _DynamicRangeFilterState();
}

class _DynamicRangeFilterState extends State<_DynamicRangeFilter> {
  late RangeValues _currentRange;
  final _minController = TextEditingController();
  final _maxController = TextEditingController();
  final _minFocus = FocusNode();
  final _maxFocus = FocusNode();

  double get _min => widget.filter.min ?? 0;
  double get _max => widget.filter.max ?? 100;

  @override
  void initState() {
    super.initState();
    _currentRange = widget.value ?? RangeValues(_min, _max);
    _syncControllers();
    // Commit typed values when a field loses focus.
    _minFocus.addListener(() {
      if (!_minFocus.hasFocus) _commitTyped();
    });
    _maxFocus.addListener(() {
      if (!_maxFocus.hasFocus) _commitTyped();
    });
  }

  @override
  void dispose() {
    _minController.dispose();
    _maxController.dispose();
    _minFocus.dispose();
    _maxFocus.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(covariant _DynamicRangeFilter oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.value != oldWidget.value) {
      _currentRange = widget.value ?? RangeValues(_min, _max);
      _syncControllers();
    }
  }

  String _plain(double v) {
    final text = v.toStringAsFixed(2);
    return text.contains('.')
        ? text.replaceFirst(RegExp(r'\.?0+$'), '')
        : text;
  }

  void _syncControllers() {
    if (!_minFocus.hasFocus) _minController.text = _plain(_currentRange.start);
    if (!_maxFocus.hasFocus) _maxController.text = _plain(_currentRange.end);
  }

  void _emit(RangeValues values) {
    // If full range is selected, clear the filter
    if (values.start == _min && values.end == _max) {
      widget.onChanged(null);
    } else {
      widget.onChanged(values);
    }
  }

  /// Parses the typed values, clamps them to the allowed range and applies them.
  void _commitTyped() {
    double parse(String t, double fallback) =>
        double.tryParse(t.trim().replaceAll(',', '.')) ?? fallback;
    var start = parse(_minController.text, _currentRange.start)
        .clamp(_min, _max)
        .toDouble();
    var end = parse(_maxController.text, _currentRange.end)
        .clamp(_min, _max)
        .toDouble();
    if (start > end) {
      final tmp = start;
      start = end;
      end = tmp;
    }
    final values = RangeValues(start, end);
    setState(() {
      _currentRange = values;
      _minController.text = _plain(start);
      _maxController.text = _plain(end);
    });
    if (values != widget.value) _emit(values);
  }

  Widget _numberField(
    TextEditingController controller,
    FocusNode focusNode,
    String hint,
    String unit,
  ) {
    return Expanded(
      child: TextField(
        controller: controller,
        focusNode: focusNode,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        inputFormatters: [
          FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
        ],
        onSubmitted: (_) => _commitTyped(),
        style: const TextStyle(fontSize: 13),
        decoration: InputDecoration(
          isDense: true,
          hintText: hint,
          suffixText: unit.isEmpty ? null : unit,
          filled: true,
          fillColor: Colors.white.withOpacity(0.05),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(6),
            borderSide: BorderSide(color: Colors.white.withOpacity(0.1)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(6),
            borderSide: BorderSide(color: Colors.white.withOpacity(0.1)),
          ),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final unit = widget.filter.unit ?? '';
    final formatValue =
        widget.filter.formatValue ?? (val) => (val as num).toStringAsFixed(0);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.filter.label,
          style: const TextStyle(fontWeight: FontWeight.bold),
          softWrap: true,
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            _numberField(_minController, _minFocus, _plain(_min), unit),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 8),
              child: Text('–'),
            ),
            _numberField(_maxController, _maxFocus, _plain(_max), unit),
          ],
        ),
        RangeSlider(
          values: _currentRange,
          min: _min,
          max: _max,
          divisions: (_max - _min > 0) ? 100 : 1,
          labels: RangeLabels(
            '${formatValue(_currentRange.start)} $unit',
            '${formatValue(_currentRange.end)} $unit',
          ),
          onChanged: (values) {
            setState(() {
              _currentRange = values;
              _syncControllers();
            });
          },
          onChangeEnd: _emit,
        ),
      ],
    );
  }
}

class _DynamicBooleanFilter extends StatelessWidget {
  final FilterDefinition filter;
  final bool? value;
  final ValueChanged<bool?> onChanged;
  final BuildContext context;

  const _DynamicBooleanFilter({
    super.key,
    required this.filter,
    required this.value,
    required this.onChanged,
    required this.context,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          filter.label,
          style: const TextStyle(fontWeight: FontWeight.bold),
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            _BooleanChip(
              label: AppLocalizations.of(context)!.any,
              isSelected: value == null,
              onSelected: () => onChanged(null),
            ),
            _BooleanChip(
              label: AppLocalizations.of(context)!.yes,
              isSelected: value == true,
              onSelected: () => onChanged(true),
            ),
            _BooleanChip(
              label: AppLocalizations.of(context)!.no,
              isSelected: value == false,
              onSelected: () => onChanged(false),
            ),
          ],
        ),
      ],
    );
  }
}

/// A custom chip widget used for the boolean ("Any", "Yes", "No") filters.
class _BooleanChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onSelected;
  const _BooleanChip({
    required this.label,
    required this.isSelected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (_) => onSelected(),
      // Style customization to match app theme if needed
    );
  }
}


/// Number of active (user-set) filters, ignoring internal marker keys.
int countActiveFilters(Map<String, dynamic> filters) =>
    filters.keys.where((k) => k != 'Compatibility').length;

/// A store-style "Filters" popup: all filters in one place, edited as a draft
/// and applied together with "Show results".
class FiltersDialog extends ConsumerStatefulWidget {
  final ComponentType componentType;
  final bool compatibilityEnabled;

  const FiltersDialog({
    super.key,
    required this.componentType,
    required this.compatibilityEnabled,
  });

  @override
  ConsumerState<FiltersDialog> createState() => _FiltersDialogState();
}

/// What the dialog returns when the user applies the filters.
class FiltersDialogResult {
  final Map<String, dynamic> filters;
  final bool compatibility;
  const FiltersDialogResult(this.filters, this.compatibility);
}

class _FiltersDialogState extends ConsumerState<FiltersDialog> {
  late Map<String, dynamic> _draft;
  late bool _compatibility;
  int _resetGeneration = 0;

  @override
  void initState() {
    super.initState();
    _draft = Map<String, dynamic>.from(
      ref.read(activeFiltersProvider(widget.componentType)),
    )..remove('Compatibility');
    _compatibility = widget.compatibilityEnabled;
  }

  void _setValue(String key, dynamic value) {
    setState(() {
      if (value == null ||
          (value is String && value.isEmpty) ||
          (value is List && value.isEmpty)) {
        _draft.remove(key);
      } else {
        _draft[key] = value;
      }
    });
  }

  void _clearAll() {
    setState(() {
      _draft.clear();
      _compatibility = false;
      _resetGeneration++; // rebuild inputs so typed text is reset too
    });
  }

  Widget _buildInput(FilterDefinition filter) {
    final key = ValueKey('${filter.key}-$_resetGeneration');
    final value = _draft[filter.key];
    void onChanged(dynamic v) => _setValue(filter.key, v);
    switch (filter.type) {
      case FilterInputType.text:
        return _DynamicTextFilter(
          key: key,
          filter: filter,
          value: value as String?,
          onChanged: onChanged,
        );
      case FilterInputType.select:
        return _DynamicSelectFilter(
          key: key,
          filter: filter,
          value: value,
          onChanged: onChanged,
        );
      case FilterInputType.range:
        return _DynamicRangeFilter(
          key: key,
          filter: filter,
          value: value as RangeValues?,
          onChanged: onChanged,
        );
      case FilterInputType.boolean:
        return _DynamicBooleanFilter(
          key: key,
          filter: filter,
          value: value as bool?,
          onChanged: onChanged,
          context: context,
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final filtersAsync =
        ref.watch(availableFiltersProvider(widget.componentType));
    final theme = Theme.of(context);
    final activeCount = _draft.length + (_compatibility ? 1 : 0);
    final size = MediaQuery.of(context).size;
    final twoColumns = size.width >= 760;

    return Dialog(
      backgroundColor: const Color(0xFF13131F),
      insetPadding: const EdgeInsets.all(16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: Colors.white.withOpacity(0.08)),
      ),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: 920,
          maxHeight: size.height * 0.88,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 16, 12, 16),
              child: Row(
                children: [
                  const Icon(Icons.tune, size: 22),
                  const SizedBox(width: 12),
                  Text(
                    AppLocalizations.of(context)!.filters,
                    style: const TextStyle(
                        fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  if (activeCount > 0) ...[
                    const SizedBox(width: 12),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 3),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.primary.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        '$activeCount active',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: theme.colorScheme.primary,
                        ),
                      ),
                    ),
                  ],
                  const Spacer(),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),

            // Body
            Flexible(
              child: filtersAsync.when(
                loading: () => const Padding(
                  padding: EdgeInsets.all(48),
                  child: Center(child: CircularProgressIndicator()),
                ),
                error: (e, s) => Padding(
                  padding: const EdgeInsets.all(48),
                  child: Center(
                    child: Text(
                      'Error loading filters',
                      style: TextStyle(color: theme.colorScheme.error),
                    ),
                  ),
                ),
                data: (filters) {
                  final cardWidth = twoColumns
                      ? (math.min(size.width - 32, 920) - 48 - 16) / 2
                      : double.infinity;
                  Widget card(Widget child) => Container(
                        width: cardWidth,
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.03),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                              color: Colors.white.withOpacity(0.06)),
                        ),
                        child: child,
                      );
                  return SingleChildScrollView(
                    padding: const EdgeInsets.all(24),
                    child: Wrap(
                      spacing: 16,
                      runSpacing: 16,
                      children: [
                        card(
                          CheckboxListTile(
                            value: _compatibility,
                            onChanged: (v) =>
                                setState(() => _compatibility = v ?? false),
                            title: Text(
                              AppLocalizations.of(context)!
                                  .compatibilityFilter,
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold),
                            ),
                            subtitle: const Text(
                              'Only parts compatible with your current build',
                              style: TextStyle(fontSize: 12),
                            ),
                            contentPadding: EdgeInsets.zero,
                            controlAffinity: ListTileControlAffinity.leading,
                            activeColor: AppColorsDark.textPurple,
                          ),
                        ),
                        ...filters.map((f) => card(_buildInput(f))),
                      ],
                    ),
                  );
                },
              ),
            ),

            // Footer
            const Divider(height: 1),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  TextButton.icon(
                    onPressed: activeCount == 0 ? null : _clearAll,
                    icon: const Icon(Icons.filter_alt_off, size: 18),
                    label: const Text('Clear all'),
                    style: TextButton.styleFrom(
                      foregroundColor: theme.colorScheme.error,
                    ),
                  ),
                  const Spacer(),
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text('Cancel'),
                  ),
                  const SizedBox(width: 8),
                  FilledButton(
                    onPressed: () => Navigator.of(context).pop(
                      FiltersDialogResult(
                        Map<String, dynamic>.from(_draft),
                        _compatibility,
                      ),
                    ),
                    style: FilledButton.styleFrom(
                      backgroundColor: const Color(0xFF00E676),
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 24, vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text(
                      'Show results',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
