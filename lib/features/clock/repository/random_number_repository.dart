import 'dart:convert';
import 'package:http/http.dart' as http;

class RandomNumberRepository {
  Future<int> fetchRandomNumber() async {
    final url = Uri.parse('http://www.randomnumberapi.com/api/v1.0/random');
    final response = await http.get(url);
    if (response.statusCode == 200) {
      final List<dynamic> json = jsonDecode(response.body);
      print('Fetched number: $json');
      return json.first as int;
    } else {
      throw Exception('Failed to load number');
    }
  }
}
