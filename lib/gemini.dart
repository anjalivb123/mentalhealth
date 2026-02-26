import 'dart:convert';
import 'package:http/http.dart' as http;

class GeminiAI {
  static const String apiKey = "AIzaSyCGFE33UQVEC8j7EnWNwAH2CaFnyQn97xQ";  //AIzaSyAtQ33CoZaM5f3FMYoi93wRY8EfJtMzG-8

  static Future<String> getResponse(String userInput) async {
    try {
      final Uri url = Uri.parse(
        "https://generativelanguage.googleapis.com/v1beta/models/gemini-2.0-flash:generateContent"

      );

      final Map<String, dynamic> requestBody = {
        "contents": [
          {
            "role": "user",
            "parts": [
              {"text": userInput}
            ]
          }
        ]
      };

      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(requestBody),
      );

      if (response.statusCode != 200) {
        return "❌ API Error: ${response.statusCode} - ${response.reasonPhrase}";
      }

      final Map<String, dynamic> data = jsonDecode(response.body);

      if (data.containsKey("error")) {
        final message = data["error"]["message"] ?? "Unknown API error";
        return "❌ Gemini API Error: $message";
      }

      final String reply =
          data["candidates"]?[0]?["content"]?["parts"]?[0]?["text"] ??
              "⚠ No valid response.";
      return reply;
    } catch (e) {
      return "❌ Internal Error: $e";
    }
  }
}