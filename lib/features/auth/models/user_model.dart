enum UserRole {
  admin('admin'),
  doctor('doctor'),
  patient('patient');

  const UserRole(this.wireName);

  final String wireName;

  bool get canSelfSignUp => this == UserRole.doctor || this == UserRole.patient;

  static UserRole fromWire(String? value) {
    final normalized = (value ?? '').trim().toLowerCase();
    return UserRole.values.firstWhere(
      (role) => role.wireName == normalized,
      orElse: () => UserRole.patient,
    );
  }
}

enum Gender {
  male('male'),
  female('female'),
  other('other');

  const Gender(this.wireName);

  final String wireName;

  static Gender? fromWire(String? value) {
    if (value == null) {
      return null;
    }
    final normalized = value.trim().toLowerCase();
    for (final gender in Gender.values) {
      if (gender.wireName == normalized) {
        return gender;
      }
    }
    return null;
  }
}

class UserModel {
  const UserModel({
    required this.id,
    required this.email,
    required this.phone,
    required this.role,
    required this.profileComplete,
    this.name = '',
    this.cnic = '',
    this.gender,
    this.dateOfBirth,
    this.provinceId = '',
    this.provinceName = '',
    this.cityId = '',
    this.cityName = '',
    this.address = '',
    this.permissions = const [],
  });

  final String id;
  final String email;
  final String phone;
  final String name;
  final String cnic;
  final Gender? gender;
  final DateTime? dateOfBirth;
  final String provinceId;
  final String provinceName;
  final String cityId;
  final String cityName;
  final String address;
  final UserRole role;
  final bool profileComplete;
  final List<String> permissions;

  String get displayName => name.trim().isEmpty ? email : name.trim();

  String get firstName {
    final trimmed = name.trim();
    if (trimmed.isEmpty) {
      return email.split('@').first;
    }
    return trimmed.split(RegExp(r'\s+')).first;
  }

  bool can(String permission) => permissions.contains(permission);

  factory UserModel.fromJson(Map<String, dynamic> json) {
    final rawDob = json['date_of_birth'] ?? json['dateOfBirth'];
    final rawPermissions = json['permissions'];
    return UserModel(
      id: (json['id'] ?? '').toString(),
      email: (json['email'] ?? '').toString(),
      phone: (json['phone'] ?? '').toString(),
      name: (json['name'] ?? json['full_name'] ?? '').toString(),
      cnic: (json['cnic'] ?? '').toString(),
      gender: Gender.fromWire(json['gender']?.toString()),
      dateOfBirth: rawDob is String && rawDob.isNotEmpty
          ? DateTime.tryParse(rawDob)
          : null,
      provinceId: (json['province_id'] ?? json['provinceId'] ?? '').toString(),
      provinceName: (json['province_name'] ?? json['provinceName'] ?? '')
          .toString(),
      cityId: (json['city_id'] ?? json['cityId'] ?? '').toString(),
      cityName: (json['city_name'] ?? json['cityName'] ?? '').toString(),
      address: (json['address'] ?? '').toString(),
      role: UserRole.fromWire(json['role']?.toString()),
      profileComplete:
          json['profile_complete'] == true || json['profileComplete'] == true,
      permissions: rawPermissions is List
          ? rawPermissions.map((item) => item.toString()).toList()
          : const [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'phone': phone,
      'name': name,
      'cnic': cnic,
      'gender': gender?.wireName,
      'date_of_birth': dateOfBirth?.toIso8601String().split('T').first,
      'province_id': provinceId,
      'province_name': provinceName,
      'city_id': cityId,
      'city_name': cityName,
      'address': address,
      'role': role.wireName,
      'profile_complete': profileComplete,
      'permissions': permissions,
    };
  }

  UserModel copyWith({
    String? id,
    String? email,
    String? phone,
    String? name,
    String? cnic,
    Gender? gender,
    DateTime? dateOfBirth,
    String? provinceId,
    String? provinceName,
    String? cityId,
    String? cityName,
    String? address,
    UserRole? role,
    bool? profileComplete,
    List<String>? permissions,
  }) {
    return UserModel(
      id: id ?? this.id,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      name: name ?? this.name,
      cnic: cnic ?? this.cnic,
      gender: gender ?? this.gender,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      provinceId: provinceId ?? this.provinceId,
      provinceName: provinceName ?? this.provinceName,
      cityId: cityId ?? this.cityId,
      cityName: cityName ?? this.cityName,
      address: address ?? this.address,
      role: role ?? this.role,
      profileComplete: profileComplete ?? this.profileComplete,
      permissions: permissions ?? this.permissions,
    );
  }
}
