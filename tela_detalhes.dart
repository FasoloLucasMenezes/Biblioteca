import 'package:flutter/material.dart';

import 'models/livro.dart';

class TelaDetalhes extends StatefulWidget {
  final Livro livro;

  const TelaDetalhes({super.key, required this.livro});

  @override
  State<TelaDetalhes> createState() => _TelaDetalhesState();
}

class _TelaDetalhesState extends State<TelaDetalhes> {
  void emprestar() {
    bool conseguiu = false;
    setState(() {
      conseguiu = widget.livro.emprestar();
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          conseguiu ? 'Empréstimo registrado' : 'Sem exemplares disponíveis',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final livro = widget.livro;
    return Scaffold(
      appBar: AppBar(
        title: Text(livro.nome),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Autor: ${livro.autor}'),
            Text('Seção: ${livro.secao}'),
            Text('ISBN: ${livro.isbn}'),
            Text('Exemplares disponíveis: ${livro.quantidade}'),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: emprestar,
              child: const Text('Emprestar um exemplar'),
            ),
          ],
        ),
      ),
    );
  }
}
