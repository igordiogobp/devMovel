import 'package:flutter/material.dart';
import 'package:front_usuarios/menu_screen.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CRUD de Usuários',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: MainMenu(), // Corrigido para MainMenu
    );
  }
}

class UsuarioList extends StatefulWidget {
  @override
  _UsuarioListState createState() => _UsuarioListState();
}

class Usuario {
  final int id;
  String nome;
  String email;

  Usuario({required this.id, required this.nome, required this.email});

  factory Usuario.fromJson(Map<String, dynamic> json) {
    return Usuario(
      id: json['id'],
      nome: json['nome'],
      email: json['email'],
    );
  }
}

class _UsuarioListState extends State<UsuarioList> {
  List<Usuario> usuarios = [];
  final String apiUrl = 'http://localhost:3000/usuarios';

  @override
  void initState() {
    super.initState();
    _getUsuarios();
  }

  Future<void> _getUsuarios() async {
    try {
      final response = await http.get(Uri.parse(apiUrl));
      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        setState(() {
          usuarios = data.map((item) => Usuario.fromJson(item)).toList();
        });
      }
    } catch (e) {
      // Tratar erro de conexão
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text('Erro de conexão com a API: $e'),
        backgroundColor: Colors.red,
      ));
    }
  }

  Future<void> _addUsuario(String nome, String email) async {
    try {
      final response = await http.post(
        Uri.parse(apiUrl),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({'nome': nome, 'email': email}),
      );
      if (response.statusCode == 201) {
        _getUsuarios();
      }
    } catch (e) {
      // Tratar erro
    }
  }

  Future<void> _updateUsuario(Usuario usuario) async {
    try {
      final response = await http.put(
        Uri.parse('$apiUrl/${usuario.id}'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({'nome': usuario.nome, 'email': usuario.email}),
      );
      if (response.statusCode == 200) {
        _getUsuarios(); // Recarrega a lista
      }
    } catch (e) {
      // Tratar erro
    }
  }

  Future<void> _deleteUsuario(int id) async {
    try {
      final response = await http.delete(Uri.parse('$apiUrl/$id'));
      if (response.statusCode == 204) {
        setState(() {
          usuarios.removeWhere((usuario) => usuario.id == id);
        });
      }
    } catch (e) {
      // Tratar erro
    }
  }

  void _showForm({Usuario? usuario}) {
    final _nomeController = TextEditingController(text: usuario?.nome ?? '');
    final _emailController = TextEditingController(text: usuario?.email ?? '');
    final isEditing = usuario != null;

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(isEditing ? 'Editar Usuário' : 'Novo Usuário'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: _nomeController,
                decoration: InputDecoration(labelText: 'Nome'),
              ),
              TextField(
                controller: _emailController,
                decoration: InputDecoration(labelText: 'Email'),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text('Cancelar'),
            ),
            ElevatedButton(
              onPressed: () {
                if (isEditing) {
                  usuario.nome = _nomeController.text;
                  usuario.email = _emailController.text;
                  _updateUsuario(usuario);
                } else {
                  _addUsuario(_nomeController.text, _emailController.text);
                }
                Navigator.of(context).pop();
              },
              child: Text('Salvar'),
            ),
          ],
        );
      },
    );
  }

  void _showDeleteConfirmation(int id) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Confirmar Exclusão'),
          content: Text('Tem certeza de que deseja excluir este usuário?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text('Cancelar'),
            ),
            TextButton(
              onPressed: () {
                _deleteUsuario(id);
                Navigator.of(context).pop();
              },
              child: Text('Excluir', style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Lista de Usuários'),
      ),
      body: ListView.builder(
        itemCount: usuarios.length,
        itemBuilder: (context, index) {
          final usuario = usuarios[index];
          return ListTile(
            title: Text(usuario.nome),
            subtitle: Text(usuario.email),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: Icon(Icons.edit, color: Colors.orange),
                  onPressed: () => _showForm(usuario: usuario),
                ),
                IconButton(
                  icon: Icon(Icons.delete, color: Colors.red),
                  onPressed: () => _showDeleteConfirmation(usuario.id),
                ),
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showForm(),
        child: Icon(Icons.add),
      ),
    );
  }
}
