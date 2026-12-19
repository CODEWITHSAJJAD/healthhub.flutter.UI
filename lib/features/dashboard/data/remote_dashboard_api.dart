import 'package:dio/dio.dart';
import 'package:healthhub_flutter_ui/core/errors/app_exception.dart';
import 'package:healthhub_flutter_ui/features/auth/models/user_model.dart';
import 'package:healthhub_flutter_ui/features/dashboard/dashboard_api.dart';
import 'package:healthhub_flutter_ui/features/dashboard/models/patient_dashboard_model.dart';

/// Dashboard endpoint paths stay in one place until the backend contract is final.
abstract final class DashboardEndpoints {
  static const patientDashboard = '/dashboard/patient';
  static const analyzeSymptoms = '/ai/triage';
}

class RemoteDashboardApi implements DashboardApi {
  RemoteDashboardApi(this._dio);

  final Dio _dio;

  Future<Response<dynamic>> _guard(
    Future<Response<dynamic>> Function() request,
  ) async {
    try {
      return await request();
    } on DioException catch (error) {
      throw AppException.fromDio(error);
    }
  }

  Map<String, dynamic> _body(Response<dynamic> response) {
    final data = response.data;
    if (data is Map) {
      final nested = data['data'];
      if (nested is Map) {
        return Map<String, dynamic>.from(nested);
      }
      return Map<String, dynamic>.from(data);
    }
    throw const AppException('Unexpected server response.');
  }

  @override
  Future<PatientDashboardModel> fetchPatientDashboard({
    required UserModel user,
  }) async {
    final response = await _guard(
      () => _dio.get<dynamic>(DashboardEndpoints.patientDashboard),
    );
    return PatientDashboardModel.fromJson(_body(response));
  }

  @override
  Future<String> analyzeSymptoms({
    required String query,
    required List<String> symptomIds,
  }) async {
    final response = await _guard(
      () => _dio.post<dynamic>(
        DashboardEndpoints.analyzeSymptoms,
        data: {'query': query, 'symptom_ids': symptomIds},
      ),
    );
    final body = _body(response);
    return (body['insight'] ?? '').toString();
  }
}
