import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/job_model.dart';

class ApiService {
  static const String apiUrl = 'https://dummyjson.com/products';

  static Future<List<JobModel>> fetchJobs() async {
    final response = await http.get(Uri.parse(apiUrl));
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final List list = data['products'];
      return list.map((e) => JobModel.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load jobs');
    }
  }
}
