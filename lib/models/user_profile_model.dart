class UserModel {
  final int id;
  final String firstName;
  final String lastName;
  final String email;
  final String username;
  final String image;
  final int age;
  final String gender;
  final String phone;

  UserModel({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.username,
    required this.image,
    required this.age,
    required this.gender,
    required this.phone,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      firstName: json['firstName'],
      lastName: json['lastName'],
      email: json['email'],
      username: json['username'],
      image: json['image'],
      age: json['age'],
      gender: json['gender'],
      phone: json['phone'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'firstName': firstName,
      'lastName': lastName,
      'email': email,
      'username': username,
      'image': image,
      'age': age,
      'gender': gender,
      'phone': phone,
    };
  }
}