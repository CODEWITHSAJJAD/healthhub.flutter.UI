import 'package:flutter/material.dart';
import 'package:healthhub_flutter_ui/core/theme/app_theme.dart';
import 'package:healthhub_flutter_ui/l10n/generated/app_localizations.dart';
import 'package:material_symbols_icons/symbols.dart';

class AppSelectOption<T> {
  const AppSelectOption({required this.value, required this.label});

  final T value;
  final String label;
}

class AppSelectField<T> extends StatelessWidget {
  const AppSelectField({
    super.key,
    required this.label,
    required this.hint,
    required this.value,
    required this.options,
    required this.onChanged,
    this.errorText,
    this.enabled = true,
    this.prefixIcon,
    this.searchHint,
  });

  final String label;
  final String hint;
  final T? value;
  final List<AppSelectOption<T>> options;
  final ValueChanged<T?> onChanged;
  final String? errorText;
  final bool enabled;
  final IconData? prefixIcon;
  final String? searchHint;

  String? get _selectedLabel {
    for (final option in options) {
      if (option.value == value) {
        return option.label;
      }
    }
    return null;
  }

  Future<void> _open(BuildContext context) async {
    final l10n = AppLocalizations.of(context);
    final selected = await showModalBottomSheet<AppSelectOption<T>>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => _OptionsSheet<T>(
        title: label,
        searchHint: searchHint ?? l10n.searchHint,
        noResultsLabel: l10n.noResults,
        options: options,
        selectedValue: value,
      ),
    );
    if (selected != null) {
      onChanged(selected.value);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final labelText = _selectedLabel;
    return Semantics(
      button: true,
      enabled: enabled,
      label: labelText == null ? '$label, $hint' : '$label, $labelText',
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.md),
        onTap: enabled ? () => _open(context) : null,
        child: InputDecorator(
          isEmpty: labelText == null,
          decoration: InputDecoration(
            labelText: label,
            errorText: errorText,
            enabled: enabled,
            prefixIcon: prefixIcon == null ? null : Icon(prefixIcon, size: 20),
            suffixIcon: Icon(
              Symbols.expand_more,
              size: 22,
              color: enabled
                  ? colors.onSurfaceVariant
                  : colors.onSurfaceVariant.withValues(alpha: 0.45),
            ),
          ),
          child: Text(
            labelText ?? hint,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: context.appText.bodyLarge.copyWith(
              color: labelText == null
                  ? colors.onSurfaceVariant.withValues(alpha: 0.75)
                  : colors.onSurface,
            ),
          ),
        ),
      ),
    );
  }
}

class _OptionsSheet<T> extends StatefulWidget {
  const _OptionsSheet({
    required this.title,
    required this.searchHint,
    required this.noResultsLabel,
    required this.options,
    required this.selectedValue,
  });

  final String title;
  final String searchHint;
  final String noResultsLabel;
  final List<AppSelectOption<T>> options;
  final T? selectedValue;

  @override
  State<_OptionsSheet<T>> createState() => _OptionsSheetState<T>();
}

class _OptionsSheetState<T> extends State<_OptionsSheet<T>> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<AppSelectOption<T>> get _filtered {
    final query = _query.trim().toLowerCase();
    if (query.isEmpty) {
      return widget.options;
    }
    return widget.options
        .where((option) => option.label.toLowerCase().contains(query))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final filtered = _filtered;
    return FractionallySizedBox(
      heightFactor: 0.78,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.xl,
          0,
          AppSpacing.xl,
          AppSpacing.lg,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(widget.title, style: context.appText.titleLarge),
            const SizedBox(height: AppSpacing.md),
            TextField(
              controller: _searchController,
              autofocus: true,
              onChanged: (value) => setState(() => _query = value),
              style: context.appText.bodyLarge,
              decoration: InputDecoration(
                hintText: widget.searchHint,
                prefixIcon: const Icon(Symbols.search, size: 20),
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            Expanded(
              child: filtered.isEmpty
                  ? Center(
                      child: Text(
                        widget.noResultsLabel,
                        style: context.appText.bodyMedium.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    )
                  : ListView.separated(
                      itemCount: filtered.length,
                      separatorBuilder: (_, _) => Divider(
                        height: 1,
                        color: colors.outlineVariant.withValues(alpha: 0.6),
                      ),
                      itemBuilder: (context, index) {
                        final option = filtered[index];
                        final selected = option.value == widget.selectedValue;
                        return ListTile(
                          contentPadding: EdgeInsets.zero,
                          title: Text(
                            option.label,
                            style: context.appText.bodyLarge.copyWith(
                              color: selected
                                  ? colors.primary
                                  : colors.onSurface,
                              fontWeight: selected
                                  ? FontWeight.w600
                                  : FontWeight.w400,
                            ),
                          ),
                          trailing: selected
                              ? Icon(Symbols.check, color: colors.primary)
                              : null,
                          onTap: () => Navigator.of(context).pop(option),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
