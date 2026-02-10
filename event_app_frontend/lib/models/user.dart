class User {
  final int id;
  final String name;
  final String email;
  final String? bio;
  final String? interests;

  User({
    required this.id,
    required this.name,
    required this.email,
    this.bio,
    this.interests,
  });

  // Convert JSON to User object
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      bio: json['bio'],
      interests: json['interests'],
    );
  }

  // Convert User object to JSON
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
      'bio': bio,
      'interests': interests,
    };
  }
}