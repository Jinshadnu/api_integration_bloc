import 'dart:convert';

import 'package:api_integration_bloc/model/user.dart';
import 'package:http/http.dart' as http;

class UserRepository {
  Future<List<User>> fetchUsers() async{
    String userUrl = "https://jsonplaceholder.typicode.com/users";
    final response = await http.get(Uri.parse(userUrl));
    if(response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((json) => User.fromJson(json)).toList();
    } else{
      throw Exception("Failed to load Users");
    }
  }
}