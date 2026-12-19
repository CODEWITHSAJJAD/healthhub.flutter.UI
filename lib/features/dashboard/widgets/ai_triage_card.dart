import 'package:flutter/material.dart';
import 'package:healthhub_flutter_ui/core/theme/app_theme.dart';
import 'package:healthhub_flutter_ui/features/dashboard/models/patient_dashboard_model.dart';
import 'package:healthhub_flutter_ui/features/dashboard/viewmodels/dashboard_viewmodel.dart';
import 'package:healthhub_flutter_ui/features/dashboard/widgets/symptom_chip.dart';
import 'package:healthhub_flutter_ui/l10n/generated/app_localizations.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:provider/provider.dart';

class AiTriageCard extends StatefulWidget {
  const AiTriageCard({super.key, required this.focusNode});

  final FocusNode focusNode;

  @override
  State<AiTriageCard> createState() => _AiTriageCardState();
}

class _AiTriageCardState extends State<AiTriageCard> {
  final _controller = TextEditingController();
  String? _validationError;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final l10n = AppLocalizations.of(context);
    final viewModel = context.read<DashboardViewModel>();
    final query = _controller.text.trim();
    if (query.isEmpty && viewModel.selectedSymptomIds.isEmpty) {
      setState(() => _validationError = l10n.aiTriageEmptyPrompt);
      return;
    }
    setState(() => _validationError = null);
    await viewModel.analyze(query);
  }

  void _voiceTap() {
    final l10n = AppLocalizations.of(context);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(l10n.aiTriageVoiceComingSoon)));
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final l10n = AppLocalizations.of(context);
    final viewModel = context.watch<DashboardViewModel>();
    final triage = viewModel.dashboard?.triage;
    if (triage == null) {
      return const SizedBox.shrink();
    }

    final errorText = _validationError ?? viewModel.triageError;
    final displayedError = errorText == null
        ? null
        : errorText.isEmpty
        ? l10n.aiTriageError
        : errorText;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: colors.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: colors.secondaryContainer,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Symbols.auto_awesome,
                  size: 22,
                  color: colors.primary,
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.aiTriageTitle,
                      style: context.appText.headlineMedium.copyWith(
                        color: colors.onSurface,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      l10n.aiTriageSubtitle,
                      style: context.appText.bodySmall.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: colors.secondaryContainer,
                  borderRadius: BorderRadius.circular(AppRadius.full),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 6,
                      height: 6,
                      decoration: const BoxDecoration(
                        color: AppColors.accent,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      viewModel.analyzing
                          ? l10n.aiTriageAnalyzing
                          : l10n.aiTriageReady,
                      style: context.appText.labelSmall.copyWith(
                        color: colors.primary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Row(
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsetsDirectional.only(
                    start: AppSpacing.md,
                    end: AppSpacing.xs,
                  ),
                  decoration: BoxDecoration(
                    color: colors.surfaceContainerLow,
                    borderRadius: BorderRadius.circular(AppRadius.md),
                    border: Border.all(color: colors.outlineVariant),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Symbols.auto_awesome,
                        size: 18,
                        color: colors.primary,
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Expanded(
                        child: TextField(
                          controller: _controller,
                          focusNode: widget.focusNode,
                          readOnly: viewModel.analyzing,
                          textInputAction: TextInputAction.search,
                          onSubmitted: (_) => _submit(),
                          onChanged: (_) {
                            if (_validationError != null) {
                              setState(() => _validationError = null);
                            }
                          },
                          style: context.appText.bodyMedium.copyWith(
                            color: colors.onSurface,
                          ),
                          decoration: InputDecoration(
                            isDense: true,
                            filled: false,
                            border: InputBorder.none,
                            enabledBorder: InputBorder.none,
                            focusedBorder: InputBorder.none,
                            disabledBorder: InputBorder.none,
                            contentPadding: const EdgeInsets.symmetric(
                              vertical: AppSpacing.md,
                            ),
                            hintText: l10n.aiTriageInputHint,
                            hintStyle: context.appText.bodyMedium.copyWith(
                              color: colors.onSurfaceVariant.withValues(
                                alpha: 0.8,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.xs),
                      Tooltip(
                        message: l10n.aiTriageAnalyzeTooltip,
                        child: Material(
                          color: colors.primary,
                          shape: const CircleBorder(),
                          child: InkWell(
                            customBorder: const CircleBorder(),
                            onTap: viewModel.analyzing ? null : _submit,
                            child: SizedBox(
                              width: 34,
                              height: 34,
                              child: viewModel.analyzing
                                  ? Padding(
                                      padding: const EdgeInsets.all(9),
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                        color: colors.onPrimary,
                                      ),
                                    )
                                  : Icon(
                                      Symbols.arrow_upward,
                                      size: 18,
                                      color: colors.onPrimary,
                                    ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Tooltip(
                message: l10n.aiTriageVoiceTooltip,
                child: Material(
                  color: colors.surfaceContainerLow,
                  shape: CircleBorder(
                    side: BorderSide(color: colors.outlineVariant),
                  ),
                  child: InkWell(
                    customBorder: const CircleBorder(),
                    onTap: _voiceTap,
                    child: SizedBox(
                      width: 44,
                      height: 44,
                      child: Icon(Symbols.mic, size: 20, color: colors.primary),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            l10n.quickSymptomCheck,
            style: context.appText.labelSmall.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: [
              for (final SymptomModel symptom in triage.symptoms)
                SymptomChip(
                  label: symptom.label,
                  selected: viewModel.isSymptomSelected(symptom.id),
                  enabled: !viewModel.analyzing,
                  onTap: () {
                    setState(() => _validationError = null);
                    viewModel.selectSymptom(symptom.id);
                  },
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Container(
            padding: const EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(
              color: colors.surfaceContainerLow,
              borderRadius: BorderRadius.circular(AppRadius.md),
              border: Border.all(
                color: displayedError == null
                    ? colors.outlineVariant
                    : colors.error.withValues(alpha: 0.5),
              ),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 1),
                  child: Icon(
                    displayedError == null
                        ? Symbols.clinical_notes
                        : Symbols.error,
                    size: 18,
                    color: displayedError == null
                        ? colors.primary
                        : colors.error,
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Text(
                    displayedError ?? viewModel.insight,
                    style: context.appText.bodySmall.copyWith(
                      color: displayedError == null
                          ? colors.onSurface
                          : colors.error,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
