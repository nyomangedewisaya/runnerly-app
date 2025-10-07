class User {
  final int id;
  final String username;
  final String email;
  final String fullName;
  final int? age;
  final String? profilePictureUrl;

  User({
    required this.id,
    required this.username,
    required this.email,
    required this.fullName,
    this.age,
    this.profilePictureUrl,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      username: json['username'],
      email: json['email'],
      fullName: json['fullName'],
      age: json['age'],
      profilePictureUrl: json['profilePictureUrl'],
    );
  }
}
