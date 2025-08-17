// ignore_for_file: public_member_api_docs, sort_constructors_first
class User {
  final String firstName;
  final String lastName;
  final String email;
  final String password;
  final bool isSubscribed;
  final String birthDate;
  final String about;

  User({
    this.firstName = '',
    this.lastName = '',
    this.email = '',
    this.password = '',
    this.isSubscribed = false,
    this.birthDate = '',
    this.about = '',
  });

  Map<String, dynamic> toMap() {
    return {
      'firstName': firstName,
      'lastName': lastName,
      'email': email,
      'password': password,
      'isSubscribed': isSubscribed,
    };
  }

  User copyWith({
    String? firstName,
    String? lastName,
    String? email,
    String? password,
    bool? isSubscribed,
    String? birthDate,
    String? about,
  }) {
    return User(
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      email: email ?? this.email,
      password: password ?? this.password,
      isSubscribed: isSubscribed ?? this.isSubscribed,
      birthDate: birthDate ?? this.birthDate,
      about: about ?? this.about,
    );
  }

  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      firstName: map['firstName'] ?? '',
      lastName: map['lastName'] ?? '',
      email: map['email'] ?? '',
      password: map['password'] ?? '',
      isSubscribed: map['isSubscribed'] ?? false,
      birthDate: map['birthDate'] ?? '',
      about: map['about'] ?? '',
    );
  }
}
