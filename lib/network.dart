import 'dart:convert';

import 'package:http/http.dart' as http;

class ApiClient {
  String baseurl = "https://fakestoreapi.com";

  Future<dynamic> getData(String endpoint) async {
    final response = await http.get(Uri.parse(baseurl + endpoint));
    return handlerequest(response);
  }

  dynamic handlerequest(http.Response response) {
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    }
    if (response.statusCode == 400) {
      throw Exception('Bad request');
    } else {
      throw Exception('Failed to load data');
    }
  }
}
