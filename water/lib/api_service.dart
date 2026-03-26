import 'dart:convert';
import 'package:http/http.dart' as http;

Future<Map<String, dynamic>> predictWaterQuality(
  Map<String, double> data,
) async {
  final response = await http.post(
    Uri.parse("http://10.0.2.2:5000/predict"), //  127.0.0.1
    headers: {"Content-Type": "application/json"},
    body: jsonEncode(data),
  );

  if (response.statusCode == 200) {
    return jsonDecode(response.body);
  } else {
    throw Exception("Backend error");
  }
}
