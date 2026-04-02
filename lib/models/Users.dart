class Users {
  String userId;
  String name;
  DateTime? dob; // 👈 cho phép null
  String roleId;
  String email;
  String password;
  String? phone;

  Users({
    required this.userId,
    required this.name,
    this.dob, // 👈 không cần required
    required this.roleId,
    required this.email,
    required this.password,
    this.phone,
  });
  Users copyWith({
    String? name,
    DateTime? dob,
    String? roleId,
    String? email,
    String? password,
    String? phone,
  }) {
    return Users(
      userId: userId,
      name: name ?? this.name,
      dob: dob ?? this.dob,
      roleId: roleId ?? this.roleId,
      email: email ?? this.email,
      password: password ?? this.password,
      phone: phone ?? this.phone,
    );
  }
}
