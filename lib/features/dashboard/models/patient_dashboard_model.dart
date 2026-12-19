enum VitalType { heartRate, bloodO2, temperature }

class VitalMetricModel {
  const VitalMetricModel({required this.type, required this.value});

  final VitalType type;
  final num value;

  factory VitalMetricModel.fromJson(Map<String, dynamic> json) {
    final rawType = (json['type'] ?? '').toString();
    final type = VitalType.values.firstWhere(
      (item) => item.name == rawType,
      orElse: () => VitalType.heartRate,
    );
    return VitalMetricModel(
      type: type,
      value: json['value'] is num
          ? json['value'] as num
          : num.tryParse('${json['value']}') ?? 0,
    );
  }

  Map<String, dynamic> toJson() => {'type': type.name, 'value': value};
}

class HealthReadinessModel {
  const HealthReadinessModel({
    required this.score,
    required this.syncedMinutesAgo,
    required this.vitals,
  });

  final int score;
  final int syncedMinutesAgo;
  final List<VitalMetricModel> vitals;

  factory HealthReadinessModel.fromJson(Map<String, dynamic> json) {
    final rawVitals = json['vitals'];
    return HealthReadinessModel(
      score: (json['score'] as num?)?.toInt() ?? 0,
      syncedMinutesAgo: (json['synced_minutes_ago'] as num?)?.toInt() ?? 0,
      vitals: rawVitals is List
          ? rawVitals
                .whereType<Map>()
                .map(
                  (item) => VitalMetricModel.fromJson(
                    Map<String, dynamic>.from(item),
                  ),
                )
                .toList()
          : const [],
    );
  }
}

class UpcomingVisitModel {
  const UpcomingVisitModel({required this.title, required this.schedule});

  final String title;
  final String schedule;

  factory UpcomingVisitModel.fromJson(Map<String, dynamic> json) {
    return UpcomingVisitModel(
      title: (json['title'] ?? '').toString(),
      schedule: (json['schedule'] ?? '').toString(),
    );
  }
}

class SymptomModel {
  const SymptomModel({required this.id, required this.label});

  final String id;
  final String label;

  factory SymptomModel.fromJson(Map<String, dynamic> json) {
    return SymptomModel(
      id: (json['id'] ?? '').toString(),
      label: (json['label'] ?? json['name'] ?? '').toString(),
    );
  }
}

class TriageConfigModel {
  const TriageConfigModel({
    required this.symptoms,
    required this.initialSymptomIds,
    required this.initialInsight,
  });

  final List<SymptomModel> symptoms;
  final List<String> initialSymptomIds;
  final String initialInsight;

  factory TriageConfigModel.fromJson(Map<String, dynamic> json) {
    final rawSymptoms = json['symptoms'];
    final rawInitial = json['initial_symptom_ids'];
    return TriageConfigModel(
      symptoms: rawSymptoms is List
          ? rawSymptoms
                .whereType<Map>()
                .map(
                  (item) =>
                      SymptomModel.fromJson(Map<String, dynamic>.from(item)),
                )
                .toList()
          : const [],
      initialSymptomIds: rawInitial is List
          ? rawInitial.map((item) => item.toString()).toList()
          : const [],
      initialInsight: (json['initial_insight'] ?? '').toString(),
    );
  }
}

class DoctorMatchModel {
  const DoctorMatchModel({
    required this.id,
    required this.name,
    required this.specialty,
    required this.distanceKm,
    required this.matchScore,
    required this.bio,
    required this.availabilityLabel,
    required this.bookingTimeLabel,
    this.imageUrl,
  });

  final String id;
  final String name;
  final String specialty;
  final double distanceKm;
  final int matchScore;
  final String bio;
  final String availabilityLabel;
  final String bookingTimeLabel;
  final String? imageUrl;

  factory DoctorMatchModel.fromJson(Map<String, dynamic> json) {
    return DoctorMatchModel(
      id: (json['id'] ?? '').toString(),
      name: (json['name'] ?? '').toString(),
      specialty: (json['specialty'] ?? '').toString(),
      distanceKm: (json['distance_km'] as num?)?.toDouble() ?? 0,
      matchScore: (json['match_score'] as num?)?.toInt() ?? 0,
      bio: (json['bio'] ?? '').toString(),
      availabilityLabel: (json['availability_label'] ?? '').toString(),
      bookingTimeLabel: (json['booking_time_label'] ?? '').toString(),
      imageUrl: json['image_url']?.toString(),
    );
  }
}

class PatientDashboardModel {
  const PatientDashboardModel({
    required this.readiness,
    required this.upcomingVisit,
    required this.triage,
    required this.doctors,
    required this.locationDistanceKm,
  });

  final HealthReadinessModel readiness;
  final UpcomingVisitModel? upcomingVisit;
  final TriageConfigModel triage;
  final List<DoctorMatchModel> doctors;
  final double locationDistanceKm;

  factory PatientDashboardModel.fromJson(Map<String, dynamic> json) {
    final rawReadiness = json['readiness'];
    final rawVisit = json['upcoming_visit'];
    final rawTriage = json['triage'];
    final rawDoctors = json['doctors'];
    return PatientDashboardModel(
      readiness: rawReadiness is Map
          ? HealthReadinessModel.fromJson(
              Map<String, dynamic>.from(rawReadiness),
            )
          : const HealthReadinessModel(
              score: 0,
              syncedMinutesAgo: 0,
              vitals: [],
            ),
      upcomingVisit: rawVisit is Map
          ? UpcomingVisitModel.fromJson(Map<String, dynamic>.from(rawVisit))
          : null,
      triage: rawTriage is Map
          ? TriageConfigModel.fromJson(Map<String, dynamic>.from(rawTriage))
          : const TriageConfigModel(
              symptoms: [],
              initialSymptomIds: [],
              initialInsight: '',
            ),
      doctors: rawDoctors is List
          ? rawDoctors
                .whereType<Map>()
                .map(
                  (item) => DoctorMatchModel.fromJson(
                    Map<String, dynamic>.from(item),
                  ),
                )
                .toList()
          : const [],
      locationDistanceKm:
          (json['location_distance_km'] as num?)?.toDouble() ?? 0,
    );
  }
}
