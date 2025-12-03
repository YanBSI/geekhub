import 'package:flutter/material.dart';
import '../models/post_model.dart';
import '../services/storage_service.dart';
import 'create_post_screen.dart';
import 'post_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final StorageService _storageService = StorageService();
  List<PostModel> _posts = [];

  @override
  void initState() {
    super.initState();
    _loadPosts();
  }

  void _loadPosts() async {
    final posts = await _storageService.getPosts();
    setState(() {
      // Ordena do mais recente para o mais antigo
      _posts = posts.reversed.toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('GeekHub Feed')),
      body: _posts.isEmpty
          ? Center(child: Text('Nenhuma postagem ainda. Crie a primeira!'))
          : ListView.builder(
              itemCount: _posts.length,
              itemBuilder: (context, index) {
                final post = _posts[index];
                return Card(
                  margin: EdgeInsets.all(8),
                  child: ListTile(
                    leading: CircleAvatar(child: Text(post.username[0])),
                    title: Text(post.username, style: TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text(
                      post.content,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    // Navegação estruturada para Detalhes 
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => PostDetailScreen(post: post),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        // Navegação estruturada para Cadastro 
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => CreatePostScreen()),
          );
          _loadPosts(); // Recarrega a lista ao voltar
        },
      ),
    );
  }
}