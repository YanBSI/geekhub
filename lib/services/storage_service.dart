import 'package:shared_preferences/shared_preferences.dart';
import '../models/post_model.dart';

class StorageService {
  static const String _key = 'geekhub_posts';

  // Salvar lista de posts
  Future<void> savePosts(List<PostModel> posts) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String encodedData = PostModel.encode(posts);
    await prefs.setString(_key, encodedData);
  }

  // Carregar lista de posts
  Future<List<PostModel>> getPosts() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? postsString = prefs.getString(_key);
    if (postsString == null) return [];
    return PostModel.decode(postsString);
  }
}