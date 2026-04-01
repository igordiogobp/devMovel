import 'package:flutter/material.dart';
import 'package:front_usuarios/main.dart'; // Para acessar o modelo Usuario
import 'package:http/http.dart' as http;
import 'dart:convert';

class UsuarioForm extends StatefulWidget {
  final Usuario? usuario;
  final Function onSave;

  UsuarioForm({this.usuario, required this.onSave});

  @override
  _UsuarioFormState createState() => _UsuarioFormState();
}

class _UsuarioFormState extends State<UsuarioForm> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nomeController;
  late TextEditingController _emailController;
  bool get isEditing => widget.usuario != null;
  final String apiUrl = 'http://localhost:3000/usuarios';

  @override
  void initState() {
    super.initState();
    _nomeController = TextEditingController(text: widget.usuario?.nome ?? '');
    _emailController = TextEditingController(text: widget.usuario?.email ?? '');
  }

  Future<void> _saveUsuario() async {
    if (_formKey.currentState!.validate()) {
      final nome = _nomeController.text;
      final email = _emailController.text;

      try {
        http.Response response;
        if (isEditing) {
          // Atualizar
          response = await http.put(
            Uri.parse('$apiUrl/${widget.usuario!.id}'),
            headers: {'Content-Type': 'application/json'},
            body: json.encode({'nome': nome, 'email': email}),
          );
        } else {
          // Criar
          response = await http.post(
            Uri.parse(apiUrl),
            headers: {'Content-Type': 'application/json'},
            body: json.encode({'nome': nome, 'email': email}),
          );
        }

        if (response.statusCode == 200 || response.statusCode == 201) {
          widget.onSave(); // Chama o callback para atualizar a lista
          Navigator.of(context).pop(); // Volta para a tela anterior
        } else {
          // Tratar erro de API
        }
      } catch (e) {
        // Tratar erro de conexão
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Editar Usuário' : 'Cadastrar Usuário'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _nomeController,
                decoration: InputDecoration(labelText: 'Nome'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Por favor, insira um nome';
                  }
                  return null;
                },
              ),
              SizedBox(height: 16),
              TextFormField(
                controller: _emailController,
                decoration: InputDecoration(labelText: 'Email'),
                validator: (value) {
                  if (value == null || value.isEmpty || !value.contains('@')) {
                    return 'Por favor, insira um email válido';
                  }
                  return null;
                },
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: _saveUsuario,
                child: Text('Salvar'),
              )
            ],
          ),
        ),
      ),
    );
  }
}
