class UserProfile {
  final String name;
  final String email;
  final String address;
  final String phone;

  const UserProfile({
    this.name = '',
    this.email = '',
    this.address = '',
    this.phone = '',
  });

  UserProfile copyWith({
    String? name,
    String? email,
    String? address,
    String? phone,
  }) {
    return UserProfile(
      name: name ?? this.name,
      email: email ?? this.email,
      address: address ?? this.address,
      phone: phone ?? this.phone,
    );
  }
}
