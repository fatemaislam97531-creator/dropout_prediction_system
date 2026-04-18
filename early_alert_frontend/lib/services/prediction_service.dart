import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/student_model.dart';

class PredictionResult {
  final int score;        // 0–100 (from prob * 100)
  final String status;   // "Dropout Possibility - YES" or "NO"

  const PredictionResult({
    required this.score,
    required this.status,
  });

  bool get isDropout => status == 'Dropout Possibility - YES';
}

class PredictionService {
  static const String _baseUrl = 'http://127.0.0.1:5000';

  Future<PredictionResult> predict(StudentModel student) async {
    final response = await http.post(
      Uri.parse('$_baseUrl/predict'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(student.toJson()),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return PredictionResult(
        score: data['score'],
        status: data['status'],
      );
    } else {
      throw Exception('Prediction failed: ${response.statusCode}');
    }
  }
}