import 'dart:convert';

class PostModel {
  final String id;
  final String username;
  final String content;
  final DateTime timestamp;

  PostModel({
    required this.id,
    required this.username,
    required this.content,
    required this.timestamp,
  });

  // Converte para Map para salvar no SharedPreferences
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'username': username,
      'content': content,
      'timestamp': timestamp.toIso8601String(),
    };
  }

  // Cria objeto a partir do Map salvo
  factory PostModel.fromMap(Map<String, dynamic> map) {
    return PostModel(
      id: map['id'],
      username: map['username'],
      content: map['content'],
      timestamp: DateTime.parse(map['timestamp']),
    );
  }

  static String encode(List<PostModel> posts) => json.encode(
        posts.map<Map<String, dynamic>>((post) => post.toMap()).toList(),
      );

  static List<PostModel> decode(String posts) =>
      (json.decode(posts) as List<dynamic>)
          .map<PostModel>((item) => PostModel.fromMap(item))
          .toList();
}