import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'models/livro.dart';
import 'tela_detalhes.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: TelaBiblioteca(),
    );
  }
}

class TelaBiblioteca extends StatefulWidget {
  const TelaBiblioteca({super.key});

  @override
  State<TelaBiblioteca> createState() => _TelaBibliotecaState();
}

class _TelaBibliotecaState extends State<TelaBiblioteca> {
  final List<Livro> livros = [];

  final nomeController = TextEditingController();
  final autorController = TextEditingController();
  final secaoController = TextEditingController();
  final isbnController = TextEditingController();
  final quantidadeController = TextEditingController();

  @override
  void initState() {
    super.initState();
    carregar();
  }

  Future<void> salvar() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> linhas = [];
    for (final l in livros) {
      linhas.add('${l.nome}|${l.autor}|${l.secao}|${l.isbn}|${l.quantidade}');
    }
    await prefs.setStringList('livros', linhas);
  }

  Future<void> carregar() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> linhas = prefs.getStringList('livros') ?? [];
    final List<Livro> lidos = [];
    for (final linha in linhas) {
      final partes = linha.split('|');
      final livro = Livro(
        nome: partes[0],
        autor: partes[1],
        secao: int.parse(partes[2]),
        isbn: partes[3],
      );
      livro.adicionarExemplares(int.parse(partes[4]));
      lidos.add(livro);
    }
    setState(() {
      livros.addAll(lidos);
    });
  }

  int get totalExemplares {
    int soma = 0;
    for (final l in livros) {
      soma = soma + l.quantidade;
    }
    return soma;
  }

  void aviso(String mensagem) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(mensagem)),
    );
  }

  void adicionar() {
    final nome = nomeController.text.trim();
    final autor = autorController.text.trim();
    final isbn = isbnController.text.trim();
    final secao = int.tryParse(secaoController.text);
    final quantidade = int.tryParse(quantidadeController.text);

    if (nome.isEmpty || autor.isEmpty) {
      aviso('Digite o nome e o autor');
      return;
    }
    if (nome.contains('|') || autor.contains('|') || isbn.contains('|')) {
      aviso('Não use o caractere | nos campos');
      return;
    }
    if (secao == null || secao < 1) {
      aviso('A seção precisa ser um número maior que zero');
      return;
    }
    if (isbn.length != 10 && isbn.length != 13) {
      aviso('O ISBN precisa ter 10 ou 13 caracteres');
      return;
    }
    if (quantidade == null || quantidade < 0) {
      aviso('A quantidade não pode ser negativa');
      return;
    }
    for (final l in livros) {
      if (l.isbn == isbn) {
        aviso('Já existe um livro com esse ISBN');
        return;
      }
    }

    final livro = Livro(nome: nome, autor: autor, secao: secao, isbn: isbn);
    livro.adicionarExemplares(quantidade);
    setState(() {
      livros.add(livro);
    });
    salvar();
    nomeController.clear();
    autorController.clear();
    secaoController.clear();
    isbnController.clear();
    quantidadeController.clear();
  }

  void remover(int index) {
    setState(() {
      livros.removeAt(index);
    });
    salvar();
  }

  Future<void> abrirDetalhes(Livro livro) async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => TelaDetalhes(livro: livro)),
    );
    setState(() {});
    salvar();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Biblioteca (${livros.length})'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: nomeController,
                        decoration: const InputDecoration(labelText: 'Nome'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextField(
                        controller: autorController,
                        decoration: const InputDecoration(labelText: 'Autor'),
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: secaoController,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(labelText: 'Seção'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextField(
                        controller: isbnController,
                        decoration: const InputDecoration(labelText: 'ISBN'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextField(
                        controller: quantidadeController,
                        keyboardType: TextInputType.number,
                        decoration:
                            const InputDecoration(labelText: 'Quantidade'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: adicionar,
                  child: const Text('Adicionar'),
                ),
              ],
            ),
          ),
          Text('Exemplares no acervo: $totalExemplares'),
          Expanded(
            child: livros.isEmpty
                ? const Center(child: Text('Nenhum livro cadastrado'))
                : ListView.builder(
                    itemCount: livros.length,
                    itemBuilder: (context, index) {
                      final livro = livros[index];
                      return Dismissible(
                        key: ValueKey(livro.isbn),
                        onDismissed: (direction) {
                          remover(index);
                        },
                        child: Card(
                          child: ListTile(
                            leading: const Icon(Icons.menu_book),
                            title: Text(livro.nome),
                            subtitle: Text(
                              '${livro.autor} · Seção ${livro.secao} · Qtd ${livro.quantidade}',
                            ),
                            trailing: IconButton(
                              icon: const Icon(Icons.delete),
                              onPressed: () {
                                remover(index);
                              },
                            ),
                            onTap: () {
                              abrirDetalhes(livro);
                            },
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
