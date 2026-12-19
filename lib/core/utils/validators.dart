import 'package:healthhub_flutter_ui/l10n/generated/app_localizations.dart';

abstract final class Validators {
  static final RegExp _emailPattern = RegExp(
    r'^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$',
  );
  static final RegExp _digitsPattern = RegExp(r'^\d+$');

  static String? required(String? value, AppLocalizations l10n) {
    if (value == null || value.trim().isEmpty) {
      return l10n.validationRequired;
    }
    return null;
  }

  static bool isEmail(String value) => _emailPattern.hasMatch(value.trim());

  static String? normalizePhone(String value) {
    var digits = value.replaceAll(RegExp(r'\D'), '');
    if (digits.startsWith('0092')) {
      digits = digits.substring(4);
      digits = '92$digits';
    } else if (digits.startsWith('92')) {
      // Already in country code form.
    } else if (digits.startsWith('0')) {
      digits = '92${digits.substring(1)}';
    } else if (digits.startsWith('3')) {
      digits = '92$digits';
    } else {
      return null;
    }

    if (digits.length != 12 || !digits.startsWith('923')) {
      return null;
    }
    return '+$digits';
  }

  static bool isPakPhone(String value) => normalizePhone(value) != null;

  static String? normalizeIdentifier(String value) {
    final trimmed = value.trim();
    if (isEmail(trimmed)) {
      return trimmed.toLowerCase();
    }
    return normalizePhone(trimmed);
  }

  static String? emailOrPhone(String? value, AppLocalizations l10n) {
    if (value == null || value.trim().isEmpty) {
      return l10n.validationRequired;
    }
    final trimmed = value.trim();
    if (trimmed.contains('@')) {
      return isEmail(trimmed) ? null : l10n.validationEmailOrPhone;
    }
    return isPakPhone(trimmed) ? null : l10n.validationEmailOrPhone;
  }

  static String normalizeCnic(String value) {
    final digits = value.replaceAll(RegExp(r'\D'), '');
    if (digits.length != 13) {
      return digits;
    }
    return '${digits.substring(0, 5)}-${digits.substring(5, 12)}-${digits.substring(12)}';
  }

  static String? cnic(String? value, AppLocalizations l10n) {
    if (value == null || value.trim().isEmpty) {
      return l10n.validationRequired;
    }
    final digits = value.replaceAll(RegExp(r'\D'), '');
    if (digits.length != 13 || !_digitsPattern.hasMatch(digits)) {
      return l10n.validationCnic;
    }
    return null;
  }

  static String? fullName(String? value, AppLocalizations l10n) {
    if (value == null || value.trim().isEmpty) {
      return l10n.validationRequired;
    }
    if (value.trim().length < 2) {
      return l10n.validationName;
    }
    return null;
  }

  static String? address(String? value, AppLocalizations l10n) {
    if (value == null || value.trim().isEmpty) {
      return l10n.validationRequired;
    }
    if (value.trim().length < 5) {
      return l10n.validationAddress;
    }
    return null;
  }

  static String? password(String? value, AppLocalizations l10n) {
    if (value == null || value.isEmpty) {
      return l10n.validationRequired;
    }
    if (value.length < 8) {
      return l10n.validationPasswordMin;
    }
    final hasUpper = value.contains(RegExp(r'[A-Z]'));
    final hasLower = value.contains(RegExp(r'[a-z]'));
    final hasDigit = value.contains(RegExp(r'\d'));
    if (!hasUpper || !hasLower || !hasDigit) {
      return l10n.validationPasswordStrong;
    }
    return null;
  }

  static String? confirmPassword(
    String? value,
    String password,
    AppLocalizations l10n,
  ) {
    if (value == null || value.isEmpty) {
      return l10n.validationRequired;
    }
    if (value != password) {
      return l10n.validationPasswordMatch;
    }
    return null;
  }

  static String? otp(String? value, AppLocalizations l10n) {
    if (value == null || value.trim().isEmpty) {
      return l10n.validationRequired;
    }
    if (!RegExp(r'^\d{6}$').hasMatch(value.trim())) {
      return l10n.validationOtp;
    }
    return null;
  }

  static String? province(String? value, AppLocalizations l10n) {
    return value == null || value.isEmpty ? l10n.validationProvince : null;
  }

  static String? city(String? value, AppLocalizations l10n) {
    return value == null || value.isEmpty ? l10n.validationCity : null;
  }

  static String? gender(Object? value, AppLocalizations l10n) {
    return value == null ? l10n.validationGender : null;
  }

  static String? dob(DateTime? value, AppLocalizations l10n) {
    if (value == null) {
      return l10n.validationDob;
    }
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    if (value.isAfter(today)) {
      return l10n.validationDobFuture;
    }
    return null;
  }

  static String? loginPassword(String? value, AppLocalizations l10n) {
    if (value == null || value.isEmpty) {
      return l10n.validationRequired;
    }
    return null;
  }
}
