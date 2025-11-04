import 'package:json_annotation/json_annotation.dart';
part 'login_response.g.dart';
@JsonSerializable()
class LoginResponse {
  final int id;
  final String username;
  final String email;
  final String firstName;
  final String lastName;
  @JsonKey(name: 'accessToken')
  final String token;
  final String? image;
  final String gender;
  final String refreshToken;

  LoginResponse({
    required this.id,
    required this.username,
    required this.email,
    required this.firstName,
    required this.lastName,
    required this.token,
    this.image,
    required this.gender,
    required this.refreshToken,
  });

  factory LoginResponse.fromJson(Map<String,dynamic> json)=>_$LoginResponseFromJson(json);

}


/*
json serializable

 */