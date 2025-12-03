import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart'; // Opcional, ou usar DateTime como ID
import '../models/post_model.dart';
import '../services/storage_service.dart';

class CreatePostScreen extends StatefulWidget {
  @override
  _CreatePostScreenState createState() => _CreatePostScreenState();
}

class _CreatePostScreenState extends State<CreatePostScreen> {
  final _formKey = GlobalKey<FormState>();
  final _userController = TextEditingController();
  final _contentController = TextEditingController();
  final StorageService _storageService = StorageService();

  void _submitPost() async {
    if (_formKey.currentState!.validate()) {
      // Cria o novo post
      final newPost = PostModel(
        id: DateTime.now().toString(), // ID simples baseado em tempo
        username: _userController.text,
        content: _contentController.text,
        timestamp: DateTime.now(),
      );

      // Lógica de Persistência: Carrega, Adiciona e Salva 
      List<PostModel> currentPosts = await _storageService.getPosts();
      currentPosts.add(newPost);
      await _storageService.savePosts(currentPosts);

      Navigator.pop(context); // Volta para a Home
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Novo Post')),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _userController,
                decoration: InputDecoration(labelText: 'Usuário (ex: @dev_master)'),
                validator: (value) => value!.isEmpty ? 'Insira um usuário' : null,
              ),
              SizedBox(height: 10),
              TextFormField(
                controller: _contentController,
                decoration: InputDecoration(labelText: 'O que você está pensando?'),
                maxLines: 4,
                validator: (value) => value!.isEmpty ? 'Escreva algo...' : null,
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: _submitPost,
                child: Text('Publicar'),
                style: ElevatedButton.styleFrom(minimumSize: Size(double.infinity, 50)),
              )
            ],
          ),
        ),
      ),
    );
  }
}