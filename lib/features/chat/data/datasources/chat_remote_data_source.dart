import "dart:convert";
import "package:http/http.dart" as http;
import "../../../../core/error/exceptions.dart";
import "../../domain/entities/message_entity.dart";
import "../models/message_model.dart";


abstract class ChatRemoteDataSource {
  Future<MessageModel> sendMessage({
    required String prompt,
    required List<String> interests,
    required List<MessageEntity> history,
  });
}

class GeminiChatRemoteDataSource implements ChatRemoteDataSource {
  final http.Client client;
  final String apiKey;
  static const _model = "gemini-1.5-flash";

  GeminiChatRemoteDataSource({required this.client, required this.apiKey});


  String _buildSystemPrompt(List<String> interests) {
    if (interests.isEmpty) {
      return "You are Bloom, a warm, encouraging AI companion inside the Daily Bloom app. "
          "Keep replies concise, practical and kind.";
    }
    final topics = interests.join(", ");
    return "You are Bloom, a warm, encouraging AI companion inside the Daily Bloom app. "
        "The user has told you they care about: $topics. "
        "Whenever it is relevant, frame your answers through the lens of these interests "
        "(for example, a Fitness user asking what to eat should get workout-nutrition framed "
        "advice, while a Finance user asking the same question might get a budgeting-conscious "
        "angle). Do not force an interest into a topic where it clearly does not fit. "
        "Keep replies concise, practical, and kind.";
  }

  @override
  Future<MessageModel> sendMessage({
    required String prompt,
    required List<String> interests,
    required List<MessageEntity> history,
  }) async {
    final uri = Uri.parse(
      "https://generativelanguage.googleapis.com/v1beta/models/$_model:generateContent?key=$apiKey",
    );

    final contents = [
      ...history.map((m) => {
        "role": m.sender == MessageSender.user ? "user" : "model",
        "parts": [
          {"text": m.text}
        ],
      }),
      {
        "role": "user",
        "parts": [
          {"text": prompt}
        ],
      },
    ];

    final body = jsonEncode({
      "systemInstruction": {
        "parts": [
          {"text": _buildSystemPrompt(interests)}
        ]
      },
      "contents": contents,
      "generationConfig": {"temperature": 0.7, "maxOutputTokens": 512},
    });

    try {
      final response = await client.post(uri, headers: {"Content-Type": "application/json"}, body: body);
      if (response.statusCode != 200) {
        throw AIServiceException("AI request failed (${response.statusCode}): ${response.body}");
      }
      final decoded = jsonDecode(response.body) as Map<String, dynamic>;
      final text = decoded["candidates"]?[0]?["content"]?["parts"]?[0]?["text"] as String?;
      if (text == null) throw AIServiceException("Empty response from AI service.");
      return MessageModel.ai(text.trim());
    } catch (e) {
      if (e is AIServiceException) rethrow;
      throw AIServiceException(e.toString());
    }
  }
}