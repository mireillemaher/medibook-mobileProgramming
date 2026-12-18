import 'dart:convert';

import 'package:http/http.dart' as http;

import '../contract/services.dart';
import '../models/doctor.dart';

class HttpDoctorApi implements DoctorApi {
  final http.Client _client;

  // Primary API:
  static const String _url = 'https://api.npoint.io/d5efefdc4ac87721263d';

  // Backup API (use only if the primary URL fails due to network restrictions):
  // static const String _url = 'https://api.npoint.io/d5efefdc4ac87721263d';
  HttpDoctorApi({http.Client? client}) : _client = client ?? http.Client();
  @override
  Future<List<Doctor>> fetchDoctors() async {
    final response = await _client.get(Uri.parse(_url));
    if (response.statusCode != 200) {
      throw Exception('Failed to load doctors (${response.statusCode})');
    }
    final data = jsonDecode(response.body) as List<dynamic>;
    return data
        .map((item) => Doctor.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
