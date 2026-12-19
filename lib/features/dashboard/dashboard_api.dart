import 'package:healthhub_flutter_ui/features/auth/models/user_model.dart';
import 'package:healthhub_flutter_ui/features/dashboard/models/patient_dashboard_model.dart';

abstract class DashboardApi {
  Future<PatientDashboardModel> fetchPatientDashboard({
    required UserModel user,
  });

  Future<String> analyzeSymptoms({
    required String query,
    required List<String> symptomIds,
  });
}
