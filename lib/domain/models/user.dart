class AppUser {
  final int id;
  final String username;
  final String email;
  final String address;
  final String createdAt;

  AppUser({
    required this.id,
    required this.username,
    required this.email,
    required this.address,
    required this.createdAt,
  });

  AppUser copyWith({
    String? username,
    String? email,
    String? address,
  }) {
    return AppUser(
      id: id,
      username: username ?? this.username,
      email: email ?? this.email,
      address: address ?? this.address,
      createdAt: createdAt,
    );
  }
}
