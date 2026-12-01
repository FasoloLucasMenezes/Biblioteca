📚 Sistema de Biblioteca

Um aplicativo desenvolvido em Flutter e Dart que simula um sistema simples de gerenciamento de biblioteca, permitindo visualizar livros cadastrados, seus respectivos autores, seções e quantidades disponíveis no acervo.

🚀 Sobre o projeto

O projeto apresenta uma interface simples e intuitiva para exibição de um catálogo de livros. Os dados são criados diretamente no código, utilizando a classe Livro, responsável por armazenar as informações e controlar a quantidade de exemplares de cada obra.

A aplicação utiliza componentes do Flutter para organizar e apresentar os livros em uma lista de cartões.

✨ Funcionalidades
📖 Exibição de livros cadastrados.
✍️ Apresentação do nome do autor de cada obra.
🗂️ Identificação da seção em que cada livro está localizado.
🔢 Controle da quantidade de exemplares disponíveis.
📚 Organização dos livros em uma lista visual.
🎨 Interface construída com os componentes Material Design do Flutter.
📋 Livros cadastrados

Atualmente, o sistema apresenta os seguintes livros:

Livro	Autor	Seção	Exemplares
Dom Casmurro	Machado de Assis	1	4
Capitães da Areia	Jorge Amado	1	2
Clean Code	Robert C. Martin	3	0
Algoritmos	Thomas Cormen	3	3
O Pequeno Príncipe	Antoine de Saint-Exupéry	2	5

Observação: O livro Clean Code está cadastrado, mas não possui exemplares disponíveis.

🛠️ Tecnologias utilizadas
Flutter: Framework utilizado para desenvolvimento da interface.
Dart: Linguagem de programação utilizada na implementação da aplicação.
Material Design: Componentes visuais utilizados na construção da interface.
📁 Estrutura do projeto
text
lib/
├── main.dart
└── models/
    └── livro.dart

main.dart: Arquivo principal da aplicação. Responsável por inicializar o aplicativo, cadastrar os livros e construir a
