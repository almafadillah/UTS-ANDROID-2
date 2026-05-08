class User {
  final String name;
  final String role;
  final String phone;
  final String address;

  User({
    required this.name,
    required this.role,
    required this.phone,
    required this.address,
  });

  // Method untuk membuat objek baru dengan beberapa data yang diubah
  User copyWith({
    String? name,
    String? role,
    String? phone,
    String? address,
  }) {
    return User(
      name: name ?? this.name,
      role: role ?? this.role,
      phone: phone ?? this.phone,
      address: address ?? this.address,
    );
  }
}