import 'package:flutter/foundation.dart';
import 'package:healthhub_flutter_ui/core/errors/app_exception.dart';
import 'package:healthhub_flutter_ui/core/utils/validators.dart';
import 'package:healthhub_flutter_ui/features/auth/models/auth_models.dart';
import 'package:healthhub_flutter_ui/features/auth/models/user_model.dart';
import 'package:healthhub_flutter_ui/features/auth/viewmodels/session_viewmodel.dart';
import 'package:pak_geodata/pak_geodata.dart';

class ProfileSetupViewModel extends ChangeNotifier {
  ProfileSetupViewModel({required SessionViewModel session})
    : _session = session;

  final SessionViewModel _session;

  final List<PakistanProvince> provinces = getAllProvinces();
  List<PakistanCity> cities = const [];

  String? provinceId;
  String? cityId;
  Gender? gender;
  DateTime? dateOfBirth;

  bool loading = false;
  String? error;
  Map<String, String> fieldErrors = const {};
  bool _disposed = false;

  PakistanProvince? get selectedProvince =>
      provinceId == null ? null : getProvinceById(provinceId!);

  PakistanCity? get selectedCity =>
      cityId == null ? null : getCityById(cityId!);

  List<PakistanCity> citiesForProvince(String? id) {
    if (id == null) {
      return const [];
    }
    return getCitiesByProvince(id);
  }

  void selectProvince(String? id) {
    if (provinceId == id) {
      return;
    }
    provinceId = id;
    cityId = null;
    cities = citiesForProvince(id);
    _notify();
  }

  void selectCity(String? id) {
    if (cityId == id) {
      return;
    }
    cityId = id;
    _notify();
  }

  void selectGender(Gender? value) {
    if (gender == value) {
      return;
    }
    gender = value;
    _notify();
  }

  void selectDateOfBirth(DateTime? value) {
    if (value == null) {
      return;
    }
    dateOfBirth = DateTime(value.year, value.month, value.day);
    _notify();
  }

  Future<bool> completeProfile({
    required String name,
    required String cnic,
    required String address,
  }) async {
    if (loading) {
      return false;
    }
    final province = selectedProvince;
    final city = selectedCity;
    final selectedGender = gender;
    final dob = dateOfBirth;
    if (province == null ||
        city == null ||
        selectedGender == null ||
        dob == null) {
      return false;
    }

    loading = true;
    error = null;
    fieldErrors = const {};
    _notify();

    try {
      final request = CompleteProfileRequest(
        name: name.trim(),
        cnic: Validators.normalizeCnic(cnic),
        gender: selectedGender,
        dateOfBirth: dob,
        provinceId: province.id,
        provinceName: province.name,
        cityId: city.id,
        cityName: city.name,
        address: address.trim(),
      );
      await _session.completeProfile(request);
      return true;
    } on AppException catch (exception) {
      error = exception.message;
      fieldErrors = exception.fieldErrors;
      return false;
    } catch (_) {
      error = 'Something went wrong. Please try again.';
      return false;
    } finally {
      loading = false;
      _notify();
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
