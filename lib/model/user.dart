class User {
  final String userId;
  final String userName;
  final String userEmail;
  final String? avatarUrl; 

  User({
    required this.userId,
    required this.userName,
    required this.userEmail,
    this.avatarUrl,
  });


  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      userId: map['user_id'] ?? '',
      userName: map['user_name'] ?? (map['user_email'] ?? 'User').split('@')[0],
      userEmail: map['user_email'] ?? '',
      avatarUrl: map['avatar_url'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'user_id': userId,
      'user_name': userName,
      'user_email': userEmail,
      'avatar_url': avatarUrl,
    };
  }
}