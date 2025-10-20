import 'dart:convert';

import 'package:bwashamo/models/user_model.dart';
import 'package:http/http.dart' as http;

class AuthService {
  String baseUrl = 'https://shamo-backend.buildwithangga.id';

  Future<UserModel> register({
    String? name,
    String? username,
    String? email,
    String? password,
  }) async {
    var url = '$baseUrl/api/register';
    var headers = {'Content-Type': 'application/json'};
    var body = jsonEncode({
      'name': name,
      'username': username,
      'email': email,
      'password': password,
    });

    var response = await http.post(
      Uri.parse(url),
      headers: headers,
      body: body,
    );

    if (response.statusCode == 200) {
      var data = jsonDecode(response.body)['data'];
      UserModel user = UserModel.fromJson(data['user']);
      // ignore: prefer_interpolation_to_compose_strings
      user.token = 'Bearer ' + data['access_token'];

      return user;
    } else {
      throw Exception('Gagal Register');
    }
  }

  Future<UserModel> login({String? email, String? password}) async {
    var url = '$baseUrl/api/login';
    var headers = {'Content-Type': 'application/json'};
    var body = jsonEncode({'email': email, 'password': password});

    var response = await http.post(
      Uri.parse(url),
      headers: headers,
      body: body,
    );

    // if (response.statusCode == 200) {
    //   var data = jsonDecode(response.body)['data'];

    //   UserModel user = UserModel.fromJson(data['user']);
    //   // ignore: prefer_interpolation_to_compose_strings
    //   user.token = 'Bearer ' + data['access_token'];

    //   return user;
    // } else {
    //   throw Exception('Gagal Login');
    // }

    Map<String, dynamic> data = {
      'user': {'name': 'user test', 'email': 'usertest@email.com'},
      'access_token': 'test_access_token',
    };

    UserModel user = UserModel.fromJson(data['user']);
    // ignore: prefer_interpolation_to_compose_strings
    user.token = 'Bearer ' + data['access_token'];

    print(user);
    return user;
  }
}
