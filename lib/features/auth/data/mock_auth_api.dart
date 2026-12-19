import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:healthhub_flutter_ui/core/errors/app_exception.dart';
import 'package:healthhub_flutter_ui/core/utils/validators.dart';
import 'package:healthhub_flutter_ui/features/auth/auth_api.dart';
import 'package:healthhub_flutter_ui/features/auth/data/mock_auth_store.dart';
import 'package:healthhub_flutter_ui/features/auth/models/auth_models.dart';
import 'package:healthhub_flutter_ui/features/auth/models/user_model.dart';
import 'package:pak_geodata/pak_geodata.dart';

class MockAuthApi implements AuthApi {
  MockAuthApi({
    required MockAuthStore store,
    DateTime Function()? clock,
    Duration latency = const Duration(milliseconds: 450),
    Random? random,
  }) : _store = store,
       _clock = clock ?? DateTime.now,
       _latency = latency,
       _random = random ?? Random.secure();

  static const demoPassword = 'Demo@1234';

  final MockAuthStore _store;
  final DateTime Function() _clock;
  final Duration _latency;
  final Random _random;

  Map<String, dynamic>? _db;
  final Map<String, _OtpSession> _otpSessions = {};

  Future<void> _ensureLoaded() async {
    if (_db != null) {
      return;
    }

    final raw = await _store.read();
    if (raw != null && raw.isNotEmpty) {
      final decoded = jsonDecode(raw);
      if (decoded is Map<String, dynamic>) {
        _db = decoded;
        return;
      }
    }

    _db = _seedDatabase();
    await _persist();
  }

  Future<void> _persist() async {
    final db = _db;
    if (db == null) {
      return;
    }
    await _store.write(jsonEncode(db));
  }

  Future<void> _wait() async {
    if (_latency > Duration.zero) {
      await Future<void>.delayed(_latency);
    }
  }

  List<Map<String, dynamic>> get _users {
    return (_db!['users'] as List<dynamic>)
        .map((item) => Map<String, dynamic>.from(item as Map))
        .toList();
  }

  Map<String, dynamic> get _accessTokens {
    return Map<String, dynamic>.from(_db!['access_tokens'] as Map);
  }

  Map<String, dynamic> get _refreshTokens {
    return Map<String, dynamic>.from(_db!['refresh_tokens'] as Map);
  }

  String _hashPassword(String password, String salt) {
    return sha256.convert(utf8.encode('$salt:$password')).toString();
  }

  String _newSalt() {
    final bytes = List<int>.generate(16, (_) => _random.nextInt(256));
    return base64UrlEncode(bytes);
  }

  String _newToken(String prefix) {
    final bytes = List<int>.generate(32, (_) => _random.nextInt(256));
    return '$prefix.${base64UrlEncode(bytes).replaceAll('=', '')}';
  }

  Map<String, dynamic> _userRecord(
    UserModel user, {
    String? salt,
    String? hash,
  }) {
    final record = <String, dynamic>{...user.toJson()};
    if (salt != null) {
      record['password_salt'] = salt;
    }
    if (hash != null) {
      record['password_hash'] = hash;
    }
    return record;
  }

  Map<String, dynamic> _seedDatabase() {
    final users = <Map<String, dynamic>>[];
    users.add(
      _buildSeedUser(
        id: 'seed-patient',
        name: 'Ayesha Khan',
        email: 'patient@demo.com',
        phone: '+923001234567',
        cnic: '35202-1234567-1',
        gender: Gender.female,
        dob: '1994-03-18',
        provinceId: 'punjab',
        provinceName: 'Punjab',
        cityId: 'lahore',
        cityName: 'Lahore',
        address: 'House 12, Block H, Gulberg II',
        role: UserRole.patient,
      ),
    );
    users.add(
      _buildSeedUser(
        id: 'seed-doctor',
        name: 'Dr. Imran Ali',
        email: 'doctor@demo.com',
        phone: '+923009876543',
        cnic: '35201-7654321-3',
        gender: Gender.male,
        dob: '1985-08-22',
        provinceId: 'punjab',
        provinceName: 'Punjab',
        cityId: 'lahore',
        cityName: 'Lahore',
        address: 'House 22, Street 4, DHA Phase 5',
        role: UserRole.doctor,
      ),
    );
    users.add(
      _buildSeedUser(
        id: 'seed-admin',
        name: 'Admin User',
        email: 'admin@demo.com',
        phone: '+923001112233',
        cnic: '35202-1112233-5',
        gender: Gender.male,
        dob: '1988-01-10',
        provinceId: 'islamabad-ict',
        provinceName: 'Islamabad',
        cityId: 'islamabad',
        cityName: 'Islamabad',
        address: 'Office 5, Blue Area',
        role: UserRole.admin,
      ),
    );

    return {
      'users': users,
      'access_tokens': <String, dynamic>{},
      'refresh_tokens': <String, dynamic>{},
      'next_user_id': 4,
    };
  }

  Map<String, dynamic> _buildSeedUser({
    required String id,
    required String name,
    required String email,
    required String phone,
    required String cnic,
    required Gender gender,
    required String dob,
    required String provinceId,
    required String provinceName,
    required String cityId,
    required String cityName,
    required String address,
    required UserRole role,
  }) {
    final salt = _newSalt();
    final user = UserModel(
      id: id,
      name: name,
      email: email,
      phone: phone,
      cnic: cnic,
      gender: gender,
      dateOfBirth: DateTime.parse(dob),
      provinceId: provinceId,
      provinceName: provinceName,
      cityId: cityId,
      cityName: cityName,
      address: address,
      role: role,
      profileComplete: true,
      permissions: _permissionsFor(role),
    );
    return _userRecord(
      user,
      salt: salt,
      hash: _hashPassword(demoPassword, salt),
    );
  }

  List<String> _permissionsFor(UserRole role) {
    switch (role) {
      case UserRole.admin:
        return const [
          'dashboard.view',
          'users.view',
          'users.manage',
          'reports.view',
          'appointments.manage',
          'settings.manage',
        ];
      case UserRole.doctor:
        return const [
          'dashboard.view',
          'patients.view',
          'appointments.view',
          'appointments.manage',
        ];
      case UserRole.patient:
        return const [
          'dashboard.view',
          'appointments.view',
          'appointments.book',
        ];
    }
  }

  Map<String, dynamic>? _findUserRecord(String id) {
    for (final user in _users) {
      if (user['id'] == id) {
        return user;
      }
    }
    return null;
  }

  Map<String, dynamic>? _findUserByIdentifier(String identifier) {
    final normalized = _normalizeIdentifier(identifier);
    if (normalized == null) {
      return null;
    }
    for (final user in _users) {
      final email = (user['email'] ?? '').toString().toLowerCase();
      final phone = (user['phone'] ?? '').toString();
      if (email == normalized || phone == normalized) {
        return user;
      }
    }
    return null;
  }

  String? _normalizeIdentifier(String identifier) {
    final trimmed = identifier.trim();
    if (Validators.isEmail(trimmed)) {
      return trimmed.toLowerCase();
    }
    return Validators.normalizePhone(trimmed);
  }

  void _pruneExpiredTokens() {
    final now = _clock().toUtc();
    final access = _accessTokens;
    final refresh = _refreshTokens;

    access.removeWhere((_, value) {
      final map = value as Map;
      return DateTime.parse(map['expires_at'].toString()).isUtc &&
          DateTime.parse(map['expires_at'].toString()).isBefore(now);
    });
    refresh.removeWhere((_, value) {
      final map = value as Map;
      return DateTime.parse(map['expires_at'].toString()).isBefore(now);
    });

    _db!['access_tokens'] = access;
    _db!['refresh_tokens'] = refresh;
  }

  ({String accessToken, String refreshToken}) _issueTokens(String userId) {
    _pruneExpiredTokens();
    final now = _clock().toUtc();
    final accessToken = _newToken('at');
    final refreshToken = _newToken('rt');
    final access = _accessTokens;
    final refresh = _refreshTokens;

    access[accessToken] = {
      'user_id': userId,
      'expires_at': now.add(const Duration(minutes: 15)).toIso8601String(),
    };
    refresh[refreshToken] = {
      'user_id': userId,
      'expires_at': now.add(const Duration(days: 30)).toIso8601String(),
    };

    _db!['access_tokens'] = access;
    _db!['refresh_tokens'] = refresh;
    return (accessToken: accessToken, refreshToken: refreshToken);
  }

  Map<String, dynamic> _requireUserForAccessToken(String accessToken) {
    final entry = _accessTokens[accessToken];
    if (entry is! Map) {
      throw const AppException(
        'Session expired. Please login again.',
        type: AppExceptionType.unauthorized,
      );
    }
    final expiresAt = DateTime.parse(entry['expires_at'].toString());
    if (!expiresAt.isAfter(_clock().toUtc())) {
      throw const AppException(
        'Session expired. Please login again.',
        type: AppExceptionType.unauthorized,
      );
    }
    final user = _findUserRecord(entry['user_id'].toString());
    if (user == null) {
      throw const AppException(
        'Session expired. Please login again.',
        type: AppExceptionType.unauthorized,
      );
    }
    return user;
  }

  AuthSessionModel _sessionFor(Map<String, dynamic> userRecord) {
    final tokens = _issueTokens(userRecord['id'].toString());
    return AuthSessionModel(
      accessToken: tokens.accessToken,
      refreshToken: tokens.refreshToken,
      user: UserModel.fromJson(userRecord),
    );
  }

  @override
  Future<AuthSessionModel> login(LoginRequest request) async {
    await _wait();
    await _ensureLoaded();

    final record = _findUserByIdentifier(request.identifier);
    if (record == null) {
      throw const AppException(
        'Invalid email, phone, or password.',
        type: AppExceptionType.validation,
      );
    }

    final salt = record['password_salt'].toString();
    final expected = record['password_hash'].toString();
    final actual = _hashPassword(request.password, salt);
    if (actual != expected) {
      throw const AppException(
        'Invalid email, phone, or password.',
        type: AppExceptionType.validation,
      );
    }

    final session = _sessionFor(record);
    await _persist();
    return session;
  }

  @override
  Future<AuthSessionModel> signup(SignupRequest request) async {
    await _wait();
    await _ensureLoaded();

    if (!request.role.canSelfSignUp) {
      throw const AppException(
        'Admin accounts cannot be created from signup.',
        type: AppExceptionType.validation,
      );
    }

    final email = request.email.trim().toLowerCase();
    final phone = Validators.normalizePhone(request.phone);
    if (!Validators.isEmail(email)) {
      throw const AppException(
        'Enter a valid email address.',
        type: AppExceptionType.validation,
        fieldErrors: {'email': 'Enter a valid email address.'},
      );
    }
    if (phone == null) {
      throw const AppException(
        'Enter a valid Pakistani mobile number.',
        type: AppExceptionType.validation,
        fieldErrors: {'phone': 'Enter a valid Pakistani mobile number.'},
      );
    }
    if (request.password.length < 8 ||
        !request.password.contains(RegExp(r'[A-Z]')) ||
        !request.password.contains(RegExp(r'[a-z]')) ||
        !request.password.contains(RegExp(r'\d'))) {
      throw const AppException(
        'Password does not meet the security requirements.',
        type: AppExceptionType.validation,
        fieldErrors: {
          'password': 'Use at least 8 characters with upper case, lower case, and a number.',
        },
      );
    }

    final duplicateEmail = _users.any(
      (user) => (user['email'] ?? '').toString().toLowerCase() == email,
    );
    final duplicatePhone = _users.any(
      (user) => (user['phone'] ?? '').toString() == phone,
    );
    if (duplicateEmail || duplicatePhone) {
      final fieldErrors = <String, String>{};
      if (duplicateEmail) {
        fieldErrors['email'] = 'An account with this email already exists.';
      }
      if (duplicatePhone) {
        fieldErrors['phone'] = 'An account with this phone already exists.';
      }
      throw AppException(
        'An account with these details already exists.',
        type: AppExceptionType.conflict,
        fieldErrors: fieldErrors,
      );
    }

    final nextId = (_db!['next_user_id'] as num?)?.toInt() ?? 1;
    final id = 'user-$nextId';
    final salt = _newSalt();
    final user = UserModel(
      id: id,
      email: email,
      phone: phone,
      role: request.role,
      profileComplete: false,
      permissions: _permissionsFor(request.role),
    );
    final record = _userRecord(
      user,
      salt: salt,
      hash: _hashPassword(request.password, salt),
    );

    final users = _users..add(record);
    _db!['users'] = users;
    _db!['next_user_id'] = nextId + 1;

    final session = _sessionFor(record);
    await _persist();
    return session;
  }

  @override
  Future<AuthSessionModel> restoreSession({
    required String refreshToken,
  }) async {
    await _wait();
    await _ensureLoaded();
    _pruneExpiredTokens();

    final entry = _refreshTokens[refreshToken];
    if (entry is! Map) {
      throw const AppException(
        'Session expired. Please login again.',
        type: AppExceptionType.unauthorized,
      );
    }
    final expiresAt = DateTime.parse(entry['expires_at'].toString());
    if (!expiresAt.isAfter(_clock().toUtc())) {
      throw const AppException(
        'Session expired. Please login again.',
        type: AppExceptionType.unauthorized,
      );
    }

    final record = _findUserRecord(entry['user_id'].toString());
    if (record == null) {
      throw const AppException(
        'Session expired. Please login again.',
        type: AppExceptionType.unauthorized,
      );
    }

    final refresh = _refreshTokens..remove(refreshToken);
    _db!['refresh_tokens'] = refresh;

    final session = _sessionFor(record);
    await _persist();
    return session;
  }

  @override
  Future<UserModel> getCurrentUser({required String accessToken}) async {
    await _wait();
    await _ensureLoaded();
    final record = _requireUserForAccessToken(accessToken);
    return UserModel.fromJson(record);
  }

  @override
  Future<UserModel> completeProfile({
    required String accessToken,
    required CompleteProfileRequest request,
  }) async {
    await _wait();
    await _ensureLoaded();
    final record = _requireUserForAccessToken(accessToken);

    final fieldErrors = <String, String>{};
    if (request.name.trim().length < 2) {
      fieldErrors['name'] = 'Enter your full name.';
    }
    final cnic = Validators.normalizeCnic(request.cnic);
    if (cnic.replaceAll('-', '').length != 13) {
      fieldErrors['cnic'] = 'Enter a valid CNIC.';
    }
    if (request.address.trim().length < 5) {
      fieldErrors['address'] = 'Enter your street address.';
    }

    final province = getProvinceById(request.provinceId);
    if (province == null) {
      fieldErrors['province_id'] = 'Select a valid province.';
    }
    final city = getCityById(request.cityId);
    if (city == null || city.provinceId != request.provinceId) {
      fieldErrors['city_id'] = 'Select a valid city for your province.';
    }

    final now = _clock();
    final today = DateTime(now.year, now.month, now.day);
    if (request.dateOfBirth.isAfter(today)) {
      fieldErrors['date_of_birth'] = 'Date of birth cannot be in the future.';
    }

    final duplicateCnic = _users.any(
      (user) =>
          user['id'] != record['id'] && (user['cnic'] ?? '').toString() == cnic,
    );
    if (duplicateCnic) {
      fieldErrors['cnic'] = 'This CNIC is already registered.';
    }

    if (fieldErrors.isNotEmpty) {
      throw AppException(
        'Please check the highlighted fields.',
        type: AppExceptionType.validation,
        fieldErrors: fieldErrors,
      );
    }

    final updated = UserModel.fromJson(record).copyWith(
      name: request.name.trim(),
      cnic: cnic,
      gender: request.gender,
      dateOfBirth: DateTime(
        request.dateOfBirth.year,
        request.dateOfBirth.month,
        request.dateOfBirth.day,
      ),
      provinceId: province!.id,
      provinceName: province.name,
      cityId: city!.id,
      cityName: city.name,
      address: request.address.trim(),
      profileComplete: true,
    );

    final users = _users;
    final index = users.indexWhere((user) => user['id'] == record['id']);
    users[index] = _userRecord(
      updated,
      salt: record['password_salt'].toString(),
      hash: record['password_hash'].toString(),
    );
    _db!['users'] = users;
    await _persist();
    return updated;
  }

  @override
  Future<void> logout({
    required String accessToken,
    required String refreshToken,
  }) async {
    await _wait();
    await _ensureLoaded();

    final access = _accessTokens..remove(accessToken);
    final refresh = _refreshTokens..remove(refreshToken);
    _db!['access_tokens'] = access;
    _db!['refresh_tokens'] = refresh;
    await _persist();
  }

  @override
  Future<OtpChallengeModel> requestPasswordReset({
    required String identifier,
  }) async {
    await _wait();
    await _ensureLoaded();
    final normalized = _normalizeIdentifier(identifier);
    if (normalized == null) {
      throw const AppException(
        'Enter a valid email or phone.',
        type: AppExceptionType.validation,
      );
    }
    final record = _findUserByIdentifier(normalized);
    if (record == null) {
      throw const AppException(
        'No account found for this email or phone.',
        type: AppExceptionType.notFound,
      );
    }

    final otp = (_random.nextInt(900000) + 100000).toString();
    final now = _clock().toUtc();
    final expiresAt = now.add(const Duration(minutes: 10));
    _otpSessions[normalized] = _OtpSession(
      identifier: normalized,
      otp: otp,
      expiresAt: expiresAt,
    );

    return OtpChallengeModel(
      destination: normalized,
      expiresAt: expiresAt,
      resendAfterSeconds: 30,
      debugOtp: otp,
    );
  }

  @override
  Future<String> verifyPasswordResetOtp({
    required String identifier,
    required String otp,
  }) async {
    await _wait();
    await _ensureLoaded();
    final normalized = _normalizeIdentifier(identifier);
    final session = normalized == null ? null : _otpSessions[normalized];
    if (session == null) {
      throw const AppException(
        'Request a new verification code.',
        type: AppExceptionType.validation,
      );
    }
    if (!session.expiresAt.isAfter(_clock().toUtc())) {
      _otpSessions.remove(normalized);
      throw const AppException(
        'Verification code expired. Request a new one.',
        type: AppExceptionType.validation,
      );
    }
    if (session.otp != otp.trim()) {
      throw const AppException(
        'Incorrect verification code.',
        type: AppExceptionType.validation,
      );
    }

    final resetToken = _newToken('reset');
    session
      ..resetToken = resetToken
      ..resetTokenExpiresAt = _clock().toUtc().add(const Duration(minutes: 15));
    return resetToken;
  }

  @override
  Future<void> resetPassword({
    required String resetToken,
    required String newPassword,
  }) async {
    await _wait();
    await _ensureLoaded();

    _OtpSession? matching;
    for (final session in _otpSessions.values) {
      if (session.resetToken == resetToken) {
        matching = session;
        break;
      }
    }

    if (matching == null ||
        matching.resetTokenExpiresAt == null ||
        !matching.resetTokenExpiresAt!.isAfter(_clock().toUtc())) {
      throw const AppException(
        'Reset session expired. Start again.',
        type: AppExceptionType.validation,
      );
    }
    if (newPassword.length < 8 ||
        !newPassword.contains(RegExp(r'[A-Z]')) ||
        !newPassword.contains(RegExp(r'[a-z]')) ||
        !newPassword.contains(RegExp(r'\d'))) {
      throw const AppException(
        'Use at least 8 characters with upper case, lower case, and a number.',
        type: AppExceptionType.validation,
      );
    }

    final record = _findUserByIdentifier(matching.identifier);
    if (record == null) {
      throw const AppException(
        'No account found for this email or phone.',
        type: AppExceptionType.notFound,
      );
    }

    final salt = _newSalt();
    final users = _users;
    final index = users.indexWhere((user) => user['id'] == record['id']);
    users[index] = _userRecord(
      UserModel.fromJson(record),
      salt: salt,
      hash: _hashPassword(newPassword, salt),
    );
    _db!['users'] = users;

    final userId = record['id'];
    final access = _accessTokens
      ..removeWhere((_, value) => (value as Map)['user_id'] == userId);
    final refresh = _refreshTokens
      ..removeWhere((_, value) => (value as Map)['user_id'] == userId);
    _db!['access_tokens'] = access;
    _db!['refresh_tokens'] = refresh;

    _otpSessions.remove(matching.identifier);
    await _persist();
  }
}

class _OtpSession {
  _OtpSession({
    required this.identifier,
    required this.otp,
    required this.expiresAt,
  });

  final String identifier;
  final String otp;
  final DateTime expiresAt;
  String? resetToken;
  DateTime? resetTokenExpiresAt;
}
