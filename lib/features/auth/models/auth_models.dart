import 'package:healthhub_flutter_ui/features/auth/models/user_model.dart';

class AuthSessionModel {
  const AuthSessionModel({
    required this.accessToken,
    required this.refreshToken,
    required this.user,
  });

  final String accessToken;
  final String refreshToken;
  final UserModel user;

  factory AuthSessionModel.fromJson(Map<String, dynamic> json) {
    final rawUser = json['user'];
    return AuthSessionModel(
      accessToken: (json['access_token'] ?? json['accessToken'] ?? '')
          .toString(),
      refreshToken: (json['refresh_token'] ?? json['refreshToken'] ?? '')
          .toString(),
      user: rawUser is Map<String, dynamic>
          ? UserModel.fromJson(rawUser)
          : const UserModel(
              id: '',
              email: '',
              phone: '',
              role: UserRole.patient,
              profileComplete: false,
            ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'access_token': accessToken,
      'refresh_token': refreshToken,
      'user': user.toJson(),
    };
  }
}

class LoginRequest {
  const LoginRequest({required this.identifier, required this.password});

  final String identifier;
  final String password;

  Map<String, dynamic> toJson() => {
    'identifier': identifier,
    'password': password,
  };
}

class SignupRequest {
  const SignupRequest({
    required this.role,
    required this.email,
    required this.phone,
    required this.password,
  });

  final UserRole role;
  final String email;
  final String phone;
  final String password;

  Map<String, dynamic> toJson() => {
    'role': role.wireName,
    'email': email,
    'phone': phone,
    'password': password,
  };
}

class CompleteProfileRequest {
  const CompleteProfileRequest({
    required this.name,
    required this.cnic,
    required this.gender,
    required this.dateOfBirth,
    required this.provinceId,
    required this.provinceName,
    required this.cityId,
    required this.cityName,
    required this.address,
  });

  final String name;
  final String cnic;
  final Gender gender;
  final DateTime dateOfBirth;
  final String provinceId;
  final String provinceName;
  final String cityId;
  final String cityName;
  final String address;

  Map<String, dynamic> toJson() => {
    'name': name,
    'cnic': cnic,
    'gender': gender.wireName,
    'date_of_birth': dateOfBirth.toIso8601String().split('T').first,
    'province_id': provinceId,
    'province_name': provinceName,
    'city_id': cityId,
    'city_name': cityName,
    'address': address,
  };
}

class OtpChallengeModel {
  const OtpChallengeModel({
    required this.destination,
    required this.expiresAt,
    required this.resendAfterSeconds,
    this.debugOtp,
  });

  final String destination;
  final DateTime expiresAt;
  final int resendAfterSeconds;
  final String? debugOtp;
}
