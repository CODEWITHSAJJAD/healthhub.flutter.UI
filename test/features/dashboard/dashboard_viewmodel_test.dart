import 'package:flutter_test/flutter_test.dart';
import 'package:healthhub_flutter_ui/features/auth/models/user_model.dart';
import 'package:healthhub_flutter_ui/features/dashboard/data/mock_dashboard_api.dart';
import 'package:healthhub_flutter_ui/features/dashboard/viewmodels/dashboard_viewmodel.dart';

void main() {
  const user = UserModel(
    id: 'seed-patient',
    email: 'patient@demo.com',
    phone: '+923001234567',
    name: 'Ayesha Khan',
    cityName: 'Lahore',
    provinceName: 'Punjab',
    role: UserRole.patient,
    profileComplete: true,
  );

  test('loads patient dashboard and triage insight from API', () async {
    final viewModel = DashboardViewModel(
      api: MockDashboardApi(latency: Duration.zero),
      user: user,
    );
    await viewModel.load();
    expect(viewModel.dashboard, isNotNull);
    expect(viewModel.dashboard!.readiness.score, 92);
    expect(viewModel.selectedSymptomIds, contains('seasonal_allergy'));
    expect(viewModel.insight, contains('Pulmonologist'));

    await viewModel.selectSymptom('dry_cough');
    expect(viewModel.selectedSymptomIds, {'dry_cough'});
    expect(viewModel.insight, contains('Dry Cough'));

    await viewModel.analyze('sore throat and headache');
    expect(viewModel.insight, contains('sore throat and headache'));
    viewModel.dispose();
  });
}
