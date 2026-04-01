import 'package:flutter/material.dart';
import 'package:front_usuarios/main.dart';
import 'package:front_usuarios/form_screen.dart';

class MainMenu extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Menu Principal'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => UsuarioForm(
                      onSave: () {
                        // Ação opcional após salvar, como navegar para a lista
                        Navigator.of(context).pushReplacement(
                          MaterialPageRoute(builder: (context) => UsuarioList())
                        );
                      },
                    ),
                  ),
                );
              },
              child: Text('CADASTRAR USUÁRIO'),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => UsuarioList()),
                );
              },
              child: Text('GERENCIAR USUÁRIO'),
            ),
          ],
        ),
      ),
    );
  }
}
