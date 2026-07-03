class UserModel {
  final int? id;
  final String fullname;
  final String email;
  final String password;
  final String createdAt;

  UserModel({
    this.id,
    required this.fullname,
    required this.email,
    required this.password,
    required this.createdAt,
  });

  factory UserModel.fromMap(Map<String, dynamic> map) => UserModel(
        id: map['id'] as int?,
        fullname: map['fullname'] as String,
        email: map['email'] as String,
        password: map['password'] as String,
        createdAt: map['created_at'] as String,
      );

  Map<String, dynamic> toMap() => {
        'id': id,
        'fullname': fullname,
        'email': email,
        'password': password,
        'created_at': createdAt,
      };
}
