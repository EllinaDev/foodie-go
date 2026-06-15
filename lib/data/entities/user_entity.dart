class UserEntity {
  final int? id;
  final String username;
  final String email;
  final String passwordHash;
  final String address;
  final String createdAt;

  UserEntity({
    this.id,
    required this.username,
    required this.email,
    required this.passwordHash,
    this.address = '',
    required this.createdAt,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'username': username,
        'email': email,
        'password_hash': passwordHash,
        'address': address,
        'created_at': createdAt,
      };

  factory UserEntity.fromMap(Map<String, dynamic> map) => UserEntity(
        id: map['id'] as int?,
        username: map['username'] as String,
        email: map['email'] as String,
        passwordHash: map['password_hash'] as String,
        address: map['address'] as String? ?? '',
        createdAt: map['created_at'] as String,
      );
}
