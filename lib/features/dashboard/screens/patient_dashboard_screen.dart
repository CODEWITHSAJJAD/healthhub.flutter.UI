import 'package:flutter/material.dart';
import 'package:healthhub_flutter_ui/core/theme/app_theme.dart';
import 'package:healthhub_flutter_ui/core/widgets/app_error_banner.dart';
import 'package:healthhub_flutter_ui/features/auth/viewmodels/session_viewmodel.dart';
import 'package:healthhub_flutter_ui/features/dashboard/models/patient_dashboard_model.dart';
import 'package:healthhub_flutter_ui/features/dashboard/viewmodels/dashboard_viewmodel.dart';
import 'package:healthhub_flutter_ui/features/dashboard/widgets/ai_triage_card.dart';
import 'package:healthhub_flutter_ui/features/dashboard/widgets/dashboard_header.dart';
import 'package:healthhub_flutter_ui/features/dashboard/widgets/doctor_matches_section.dart';
import 'package:healthhub_flutter_ui/features/dashboard/widgets/health_readiness_card.dart';
import 'package:healthhub_flutter_ui/features/dashboard/widgets/upcoming_visit_card.dart';
import 'package:healthhub_flutter_ui/l10n/generated/app_localizations.dart';
import 'package:provider/provider.dart';

class PatientDashboardScreen extends StatefulWidget {
  const PatientDashboardScreen({super.key, this.onSeeAllDoctors});

  final VoidCallback? onSeeAllDoctors;

  @override
  State<PatientDashboardScreen> createState() => PatientDashboardScreenState();
}

class PatientDashboardScreenState extends State<PatientDashboardScreen> {
  final _scrollController = ScrollController();
  final _triageFocusNode = FocusNode();
  final _triageKey = GlobalKey();

  @override
  void dispose() {
    _scrollController.dispose();
    _triageFocusNode.dispose();
    super.dispose();
  }

  void focusTriage() {
    final triageContext = _triageKey.currentContext;
    if (triageContext != null) {
      Scrollable.ensureVisible(
        triageContext,
        duration: const Duration(milliseconds: 280),
        curve: Curves.easeOutCubic,
        alignment: 0.05,
      );
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _triageFocusNode.requestFocus();
      }
    });
  }

  void _showSnack(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final user = context.watch<SessionViewModel>().user;
    if (user == null) {
      return const SizedBox.shrink();
    }

    return Consumer<DashboardViewModel>(
      builder: (context, viewModel, _) {
        final dashboard = viewModel.dashboard;

        if (dashboard == null) {
          return SafeArea(
            bottom: false,
            child: Column(
              children: [
                DashboardHeader(
                  user: user,
                  onNotifications: () =>
                      _showSnack(l10n.notificationsPlaceholder),
                ),
                Expanded(
                  child: viewModel.loading
                      ? Center(
                          child: CircularProgressIndicator(
                            color: context.colors.primary,
                          ),
                        )
                      : Center(
                          child: SingleChildScrollView(
                            padding: const EdgeInsets.all(AppSpacing.page),
                            child: ConstrainedBox(
                              constraints: const BoxConstraints(maxWidth: 460),
                              child: AppErrorBanner(
                                message: viewModel.error.isEmpty
                                    ? l10n.dashboardLoadError
                                    : viewModel.error,
                                retryLabel: l10n.retry,
                                onRetry: viewModel.load,
                              ),
                            ),
                          ),
                        ),
                ),
              ],
            ),
          );
        }

        return SafeArea(
          bottom: false,
          child: RefreshIndicator(
            onRefresh: viewModel.load,
            color: context.colors.primary,
            child: ListView(
              controller: _scrollController,
              physics: const AlwaysScrollableScrollPhysics(),
              padding: EdgeInsets.zero,
              children: [
                DashboardHeader(
                  user: user,
                  locationDistanceKm: dashboard.locationDistanceKm,
                  onNotifications: () =>
                      _showSnack(l10n.notificationsPlaceholder),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.page,
                    0,
                    AppSpacing.page,
                    AppSpacing.xl,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      if (viewModel.hasError) ...[
                        AppErrorBanner(
                          message: viewModel.error.isEmpty
                              ? l10n.dashboardLoadError
                              : viewModel.error,
                          retryLabel: l10n.retry,
                          onRetry: viewModel.load,
                        ),
                        const SizedBox(height: AppSpacing.lg),
                      ],
                      HealthReadinessCard(readiness: dashboard.readiness),
                      if (dashboard.upcomingVisit != null) ...[
                        const SizedBox(height: AppSpacing.sm),
                        UpcomingVisitCard(
                          visit: dashboard.upcomingVisit!,
                          onTap: () => _showSnack(l10n.visitDetailsPlaceholder),
                        ),
                      ],
                      const SizedBox(height: AppSpacing.lg),
                      KeyedSubtree(
                        key: _triageKey,
                        child: AiTriageCard(focusNode: _triageFocusNode),
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      DoctorMatchesSection(
                        doctors: dashboard.doctors,
                        onSeeAll:
                            widget.onSeeAllDoctors ??
                            () => _showSnack(l10n.doctorsPlaceholder),
                        onBook: (DoctorMatchModel doctor) =>
                            _showSnack(l10n.bookingPlaceholder),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
