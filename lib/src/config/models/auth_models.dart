class LoginRequest {
  final String email;
  final String password;

  LoginRequest({required this.email, required this.password});

  Map<String, dynamic> toJson() => {
        'email': email,
        'password': password,
      };
}

class RegisterRequest {
  final String email;
  final String password;
  final String firstName;
  final String lastName;

  RegisterRequest({required this.email, required this.password, required this.firstName, required this.lastName});

  Map<String, dynamic> toJson() => {
        'email': email,
        'password': password,
        'first_name': firstName,
        'last_name': lastName,
      };
}

class LoginResponse {
  final String? token;
  // final UserModel? user;

  LoginResponse({this.token});

  factory LoginResponse.fromJson(Map<String, dynamic> json) => LoginResponse(
        token: json['token'],
        // user: json['user'] != null ? UserModel.fromJson(json['user']) : null,
      );
}

class ResetPasswordRequest {
  final String otp;
  final String newPassword;
  final String repeatPassword;

  ResetPasswordRequest({required this.otp, required this.newPassword, required this.repeatPassword});

  Map<String, dynamic> toJson() => {
        'password': otp,
        'new_password': newPassword,
        'repeat_password': repeatPassword,
      };
}

// class UserModel {
//   final String id;
//   final String email;
//   final String? name;

//   UserModel({required this.id, required this.email, this.name});

//   factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
//         id: json['id'],
//         email: json['email'],
//         name: json['name'],
//       );

//   Map<String, dynamic> toJson() => {
//         'id': id,
//         'email': email,
//         'name': name,
//       };
// }