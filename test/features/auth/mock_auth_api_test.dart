import 'package:flutter_test/flutter_test.dart';
import 'package:healthhub_flutter_ui/core/errors/app_exception.dart';
import 'package:healthhub_flutter_ui/features/auth/data/mock_auth_api.dart';
import 'package:healthhub_flutter_ui/features/auth/data/mock_auth_store.dart';
import 'package:healthhub_flutter_ui/features/auth/models/auth_models.dart';
import 'package:healthhub_flutter_ui/features/auth/models/user_model.dart';
import 'package:healthhub_flutter_ui/features/auth/viewmodels/session_viewmodel.dart';
import 'package:healthhub_flutter_ui/core/storage/session_storage.dart';
import 'package:pak_geodata/pak_geodata.dart';

import '../../support/in_memory_store.dart';

void main() {
  late InMemoryStore store;
  late MockAuthApi api;

  setUp(() {
    store = InMemoryStore();
    api = MockAuthApi(store: MockAuthStore(store), latency: Duration.zero);
  });

  test('demo accounts login and carry role permissions', () async {
    for (final entry in {
      'patient@demo.com': UserRole.patient,
      'doctor@demo.com': UserRole.doctor,
      'admin@demo.com': UserRole.admin,
    }.entries) {
      final session = await api.login(
        LoginRequest(identifier: entry.key, password: MockAuthApi.demoPassword),
      );
      expect(session.user.role, entry.value);
      expect(session.user.profileComplete, isTrue);
      expect(session.accessToken, isNotEmpty);
      expect(session.refreshToken, isNotEmpty);
      expect(session.user.permissions, isNotEmpty);
    }
  });

  test('rejects invalid credentials', () async {
    await expectLater(
      api.login(
        const LoginRequest(
          identifier: 'patient@demo.com',
          password: 'Wrong@1234',
        ),
      ),
      throwsA(
        isA<AppException>().having(
          (error) => error.type,
          'type',
          AppExceptionType.validation,
        ),
      ),
    );
  });

  test('doctor signup requires profile setup before restoration', () async {
    final session = await api.signup(
      const SignupRequest(
        role: UserRole.doctor,
        email: 'new.doctor@example.com',
        phone: '03011234567',
        password: 'Strong@123',
      ),
    );
    expect(session.user.role, UserRole.doctor);
    expect(session.user.profileComplete, isFalse);

    final province = getAllProvinces().first;
    final city = getCitiesByProvince(province.id).first;
    final updated = await api.completeProfile(
      accessToken: session.accessToken,
      request: CompleteProfileRequest(
        name: 'Dr. Ayesha Tariq',
        cnic: '35202-1234567-9',
        gender: Gender.female,
        dateOfBirth: DateTime(1988, 4, 12),
        provinceId: province.id,
        provinceName: province.name,
        cityId: city.id,
        cityName: city.name,
        address: 'House 12, Street 3, Gulberg',
      ),
    );
    expect(updated.profileComplete, isTrue);
    expect(updated.name, 'Dr. Ayesha Tariq');
    expect(updated.cnic, '35202-1234567-9');

    final login = await api.login(
      const LoginRequest(
        identifier: 'new.doctor@example.com',
        password: 'Strong@123',
      ),
    );
    expect(login.user.profileComplete, isTrue);
  });

  test('admin cannot self sign up and duplicates are rejected', () async {
    await expectLater(
      api.signup(
        const SignupRequest(
          role: UserRole.admin,
          email: 'admin2@example.com',
          phone: '03011234567',
          password: 'Strong@123',
        ),
      ),
      throwsA(
        isA<AppException>().having(
          (error) => error.type,
          'type',
          AppExceptionType.validation,
        ),
      ),
    );

    await expectLater(
      api.signup(
        const SignupRequest(
          role: UserRole.patient,
          email: 'patient@demo.com',
          phone: '03011234567',
          password: 'Strong@123',
        ),
      ),
      throwsA(
        isA<AppException>().having(
          (error) => error.fieldErrors.keys,
          'field errors',
          contains('email'),
        ),
      ),
    );
  });

  test('forgot password completes OTP and reset flow', () async {
    final challenge = await api.requestPasswordReset(
      identifier: 'patient@demo.com',
    );
    expect(challenge.debugOtp, isNotNull);
    expect(challenge.debugOtp!.length, 6);

    await expectLater(
      api.verifyPasswordResetOtp(identifier: 'patient@demo.com', otp: '000000'),
      throwsA(isA<AppException>()),
    );

    final resetToken = await api.verifyPasswordResetOtp(
      identifier: 'patient@demo.com',
      otp: challenge.debugOtp!,
    );
    await api.resetPassword(
      resetToken: resetToken,
      newPassword: 'NewStrong@123',
    );

    await expectLater(
      api.login(
        const LoginRequest(
          identifier: 'patient@demo.com',
          password: MockAuthApi.demoPassword,
        ),
      ),
      throwsA(isA<AppException>()),
    );
    final session = await api.login(
      const LoginRequest(
        identifier: 'patient@demo.com',
        password: 'NewStrong@123',
      ),
    );
    expect(session.user.email, 'patient@demo.com');
  });

  test('session view model restores, logs out and clears tokens', () async {
    final storage = SecureSessionStorage(store);
    final sessionVm = SessionViewModel(authApi: api, storage: storage);
    await sessionVm.restoreSession();
    expect(sessionVm.status, SessionStatus.unauthenticated);

    await sessionVm.login(
      const LoginRequest(
        identifier: 'patient@demo.com',
        password: MockAuthApi.demoPassword,
      ),
    );
    expect(sessionVm.status, SessionStatus.authenticated);
    expect(await storage.readAccessToken(), isNotNull);

    final restoredVm = SessionViewModel(authApi: api, storage: storage);
    await restoredVm.restoreSession();
    expect(restoredVm.status, SessionStatus.authenticated);
    expect(restoredVm.user?.email, 'patient@demo.com');

    await restoredVm.logout();
    expect(restoredVm.status, SessionStatus.unauthenticated);
    expect(await storage.readAccessToken(), isNull);
    expect(await storage.readRefreshToken(), isNull);
  });
}
