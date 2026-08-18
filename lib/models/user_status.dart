class UserStatus {
  final bool? online;
  final dynamic lastSeen;

  UserStatus(this.online, this.lastSeen);

  UserStatus copyWith({bool? online, dynamic lastSeen}) {
    return UserStatus(online ?? this.online, lastSeen ?? this.lastSeen);
  }

  Map<String, dynamic> toJson() => {
        'isOnline': online,
        'last_seen': lastSeen,
      };

  factory UserStatus.fromJson(Map<dynamic, dynamic> map) {
    return UserStatus(
      map['isOnline'] as bool?,
      map['last_seen'],
    );
  }
}
