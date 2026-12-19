import 'package:healthhub_flutter_ui/core/errors/app_exception.dart';
import 'package:healthhub_flutter_ui/features/auth/models/user_model.dart';
import 'package:healthhub_flutter_ui/features/dashboard/dashboard_api.dart';
import 'package:healthhub_flutter_ui/features/dashboard/models/patient_dashboard_model.dart';

class MockDashboardApi implements DashboardApi {
  MockDashboardApi({this.latency = const Duration(milliseconds: 350)});

  final Duration latency;

  static const _symptoms = <SymptomModel>[
    SymptomModel(id: 'seasonal_allergy', label: 'Seasonal Allergy'),
    SymptomModel(id: 'dry_cough', label: 'Dry Cough'),
    SymptomModel(id: 'mild_fever', label: 'Mild Fever'),
    SymptomModel(id: 'sinus_pressure', label: 'Sinus Pressure'),
  ];

  Future<void> _wait() async {
    if (latency > Duration.zero) {
      await Future<void>.delayed(latency);
    }
  }

  @override
  Future<PatientDashboardModel> fetchPatientDashboard({
    required UserModel user,
  }) async {
    await _wait();
    return const PatientDashboardModel(
      locationDistanceKm: 2.0,
      readiness: HealthReadinessModel(
        score: 92,
        syncedMinutesAgo: 4,
        vitals: [
          VitalMetricModel(type: VitalType.heartRate, value: 72),
          VitalMetricModel(type: VitalType.bloodO2, value: 98),
          VitalMetricModel(type: VitalType.temperature, value: 98.6),
        ],
      ),
      upcomingVisit: UpcomingVisitModel(
        title: 'Video Follow-up • Dr. Sana Malik',
        schedule: 'Tomorrow, 10:00 AM • ENT Clinic',
      ),
      triage: TriageConfigModel(
        symptoms: _symptoms,
        initialSymptomIds: ['seasonal_allergy'],
        initialInsight: 'Based on Seasonal Allergy, HealthHub AI recommends a Pulmonologist or ENT specialist within 2 km.',
      ),
      doctors: [
        DoctorMatchModel(
          id: 'dr-sana-malik',
          name: 'Dr. Sana Malik, MD',
          specialty: 'Pulmonologist',
          distanceKm: 1.1,
          matchScore: 98,
          bio: 'Specializes in seasonal respiratory allergies, persistent cough, and airway diagnostics.',
          availabilityLabel: 'Today, 2:30 PM',
          bookingTimeLabel: '2:30 PM',
        ),
        DoctorMatchModel(
          id: 'dr-hamza-sheikh',
          name: 'Dr. Hamza Sheikh, MD',
          specialty: 'ENT Specialist',
          distanceKm: 1.8,
          matchScore: 94,
          bio: 'Treats sinus congestion, throat irritation, and acute seasonal allergy flare-ups.',
          availabilityLabel: 'Today, 4:15 PM',
          bookingTimeLabel: '4:15 PM',
        ),
      ],
    );
  }

  @override
  Future<String> analyzeSymptoms({
    required String query,
    required List<String> symptomIds,
  }) async {
    await _wait();
    final trimmedQuery = query.trim();
    final names = [
      for (final symptom in _symptoms)
        if (symptomIds.contains(symptom.id)) symptom.label,
    ];
    if (trimmedQuery.isEmpty && names.isEmpty) {
      throw const AppException(
        'Select a symptom or describe how you feel.',
        type: AppExceptionType.validation,
      );
    }

    if (trimmedQuery.isNotEmpty) {
      return 'Based on "$trimmedQuery", HealthHub AI recommends a General Physician within 2 km.';
    }

    final joined = names.join(', ');
    if (symptomIds.contains('mild_fever')) {
      return 'Based on $joined, HealthHub AI recommends a General Physician within 2 km.';
    }
    if (symptomIds.contains('dry_cough') ||
        symptomIds.contains('sinus_pressure')) {
      return 'Based on $joined, HealthHub AI recommends an ENT specialist or Pulmonologist within 2 km.';
    }
    return 'Based on $joined, HealthHub AI recommends a Pulmonologist or ENT specialist within 2 km.';
  }
}
