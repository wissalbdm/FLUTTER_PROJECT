class User {
  final String id;
  final String email;
  final String password;

  User({required this.id, required this.email, required this.password});

  Map<String, dynamic> toJson() => {'id': id, 'email': email, 'password': password};
  factory User.fromJson(Map<String, dynamic> json) => User(
      id: json['id'], email: json['email'], password: json['password']
  );
}