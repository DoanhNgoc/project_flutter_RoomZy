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
}
