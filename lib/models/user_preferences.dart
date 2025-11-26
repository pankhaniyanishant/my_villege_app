class UserPreferences {
  final String userId;
  final bool notificationsEnabled;
  final bool emailNotifications;
  final bool pushNotifications;
  final bool darkModeEnabled;
  final String language;
  final DateTime? updatedAt;

  UserPreferences({
    required this.userId,
    this.notificationsEnabled = true,
    this.emailNotifications = true,
    this.pushNotifications = true,
    this.darkModeEnabled = false,
    this.language = 'en',
    this.updatedAt,
  });

  // Create UserPreferences from Firestore document
  factory UserPreferences.fromMap(Map<String, dynamic> map) {
    return UserPreferences(
      userId: map['userId'] ?? '',
      notificationsEnabled: map['notificationsEnabled'] ?? true,
      emailNotifications: map['emailNotifications'] ?? true,
      pushNotifications: map['pushNotifications'] ?? true,
      darkModeEnabled: map['darkModeEnabled'] ?? false,
      language: map['language'] ?? 'en',
      updatedAt: map['updatedAt']?.toDate(),
    );
  }

  // Convert UserPreferences to Map for Firestore
  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'notificationsEnabled': notificationsEnabled,
      'emailNotifications': emailNotifications,
      'pushNotifications': pushNotifications,
      'darkModeEnabled': darkModeEnabled,
      'language': language,
      'updatedAt': updatedAt,
    };
  }

  // Create a copy of UserPreferences with updated values
  UserPreferences copyWith({
    String? userId,
    bool? notificationsEnabled,
    bool? emailNotifications,
    bool? pushNotifications,
    bool? darkModeEnabled,
    String? language,
    DateTime? updatedAt,
  }) {
    return UserPreferences(
      userId: userId ?? this.userId,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      emailNotifications: emailNotifications ?? this.emailNotifications,
      pushNotifications: pushNotifications ?? this.pushNotifications,
      darkModeEnabled: darkModeEnabled ?? this.darkModeEnabled,
      language: language ?? this.language,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  String toString() {
    return 'UserPreferences(userId: $userId, notificationsEnabled: $notificationsEnabled, emailNotifications: $emailNotifications, pushNotifications: $pushNotifications, darkModeEnabled: $darkModeEnabled, language: $language, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is UserPreferences &&
        other.userId == userId &&
        other.notificationsEnabled == notificationsEnabled &&
        other.emailNotifications == emailNotifications &&
        other.pushNotifications == pushNotifications &&
        other.darkModeEnabled == darkModeEnabled &&
        other.language == language &&
        other.updatedAt == updatedAt;
  }

  @override
  int get hashCode {
    return userId.hashCode ^
        notificationsEnabled.hashCode ^
        emailNotifications.hashCode ^
        pushNotifications.hashCode ^
        darkModeEnabled.hashCode ^
        language.hashCode ^
        updatedAt.hashCode;
  }
}
