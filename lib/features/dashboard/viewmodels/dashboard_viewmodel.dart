import 'package:flutter/foundation.dart';
import 'package:healthhub_flutter_ui/core/errors/app_exception.dart';
import 'package:healthhub_flutter_ui/features/auth/models/user_model.dart';
import 'package:healthhub_flutter_ui/features/dashboard/dashboard_api.dart';
import 'package:healthhub_flutter_ui/features/dashboard/models/patient_dashboard_model.dart';

class DashboardViewModel extends ChangeNotifier {
  DashboardViewModel({required DashboardApi api, required UserModel user})
    : _api = api,
      _user = user;

  final DashboardApi _api;
  final UserModel _user;

  PatientDashboardModel? _dashboard;
  bool _loading = false;
  String? _error;
  bool _analyzing = false;
  String? _triageError;
  String _insight = '';
  Set<String> _selectedSymptomIds = <String>{};
  int _analysisToken = 0;
  bool _disposed = false;

  PatientDashboardModel? get dashboard => _dashboard;

  bool get loading => _loading;

  bool get hasError => _error != null;

  String get error => _error ?? '';

  bool get analyzing => _analyzing;

  String? get triageError => _triageError;

  String get insight => _insight;

  Set<String> get selectedSymptomIds =>
      Set<String>.unmodifiable(_selectedSymptomIds);

  bool isSymptomSelected(String id) => _selectedSymptomIds.contains(id);

  Future<void> load() async {
    if (_loading) {
      return;
    }
    _loading = true;
    _error = null;
    _notify();

    try {
      final data = await _api.fetchPatientDashboard(user: _user);
      _dashboard = data;
      _insight = data.triage.initialInsight;
      final availableIds = data.triage.symptoms
          .map((symptom) => symptom.id)
          .toSet();
      _selectedSymptomIds = data.triage.initialSymptomIds
          .where(availableIds.contains)
          .toSet();
      _triageError = null;
      _analysisToken++;
      _analyzing = false;
    } on AppException catch (exception) {
      _error = exception.message;
    } catch (_) {
      _error = '';
    } finally {
      _loading = false;
      _notify();
    }
  }

  Future<void> selectSymptom(String id) async {
    final data = _dashboard;
    if (data == null || _selectedSymptomIds.contains(id)) {
      return;
    }
    _selectedSymptomIds = <String>{id};
    _triageError = null;
    _notify();
    await _runAnalysis(query: '');
  }

  Future<void> analyze(String query) async {
    final trimmed = query.trim();
    if (trimmed.isEmpty && _selectedSymptomIds.isEmpty) {
      _triageError = null;
      _notify();
      return;
    }
    await _runAnalysis(query: trimmed);
  }

  Future<void> _runAnalysis({required String query}) async {
    final token = ++_analysisToken;
    _analyzing = true;
    _triageError = null;
    _notify();

    try {
      final result = await _api.analyzeSymptoms(
        query: query,
        symptomIds: _selectedSymptomIds.toList(),
      );
      if (token != _analysisToken || _disposed) {
        return;
      }
      _insight = result;
    } on AppException catch (exception) {
      if (token != _analysisToken || _disposed) {
        return;
      }
      _triageError = exception.message;
    } catch (_) {
      if (token != _analysisToken || _disposed) {
        return;
      }
      _triageError = '';
    } finally {
      if (token == _analysisToken) {
        _analyzing = false;
        _notify();
      }
    }
  }

  void _notify() {
    if (!_disposed) {
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
