Clube de Xadrez ♟️
Aplicativo desenvolvido em Flutter para o gerenciamento de jogadores de um clube de xadrez.
Funcionalidades
- Cadastrar jogadores: permite informar nome, categoria e equipe.
- Listar jogadores: exibe os jogadores cadastrados e suas informações.
- Editar jogadores: permite atualizar os dados de um jogador existente.
- Excluir jogadores: remove um jogador após uma confirmação.
- Validar formulário: impede o salvamento de campos vazios ou preenchidos apenas com espaços.

Tecnologias utilizadas
- Flutter
- Dart
- Material UI

Armazenamento dos dados
Os jogadores são mantidos em uma lista na memória durante a execução do aplicativo. O projeto não utiliza banco de dados; por isso, os registros são perdidos quando o aplicativo é encerrado.

Estrutura principal
clube_xadrez/
├── lib/
│   └── main.dart
├── test/
│   └── widget_test.dart
├── pubspec.yaml
└── README.md