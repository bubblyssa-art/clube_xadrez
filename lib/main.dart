import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const ClubeXadrezApp());
}

// Modelo que representa um jogador do clube.
class Jogador {
  String nome;
  String categoria;
  String equipe;

  Jogador({required this.nome, required this.categoria, required this.equipe});
}

// Configuração principal do aplicativo.
class ClubeXadrezApp extends StatelessWidget {
  const ClubeXadrezApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Clube de Xadrez',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const ListaJogadoresPage(),
    );
  }
}

// Tela que apresenta a lista de jogadores.
class ListaJogadoresPage extends StatefulWidget {
  const ListaJogadoresPage({super.key});

  @override
  State<ListaJogadoresPage> createState() => _ListaJogadoresPageState();
}

class _ListaJogadoresPageState extends State<ListaJogadoresPage> {
  // Lista mantida em memória enquanto o aplicativo estiver aberto.
  final List<Jogador> _jogadores = [
    Jogador(nome: 'Pedro', categoria: 'Iniciante', equipe: 'Torre'),
  ];

  // Abre o formulário. Sem jogador = cadastro; com jogador = edição.
  Future<void> _abrirFormulario({Jogador? jogador}) async {
    final resultado = await Navigator.push<Jogador>(
      context,
      MaterialPageRoute(
        builder: (context) => FormularioJogadorPage(jogador: jogador),
      ),
    );

    if (!mounted || resultado == null) {
      return;
    }

    setState(() {
      if (jogador == null) {
        // Cadastro de um novo jogador.
        _jogadores.add(resultado);
      } else {
        // Substitui o registro existente, sem criar duplicata.
        final indice = _jogadores.indexOf(jogador);
        if (indice != -1) {
          _jogadores[indice] = resultado;
        }
      }
    });
  }

  // Pergunta antes de remover o jogador.
  Future<void> _confirmarExclusao(Jogador jogador) async {
    final confirmar = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Excluir jogador'),
          content: Text('Deseja excluir ${jogador.nome}?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancelar'),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Excluir'),
            ),
          ],
        );
      },
    );

    if (confirmar == true && mounted) {
      setState(() {
        _jogadores.remove(jogador);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Clube de Xadrez'), centerTitle: true),
      body: _jogadores.isEmpty
          ? const Center(child: Text('Nenhum jogador cadastrado.'))
          : ListView.builder(
              itemCount: _jogadores.length,
              itemBuilder: (context, index) {
                final jogador = _jogadores[index];

                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  child: ListTile(
                    leading: const CircleAvatar(child: Icon(Icons.person)),
                    title: Text(jogador.nome),
                    subtitle: Text(
                      'Categoria: ${jogador.categoria}\n'
                      'Equipe: ${jogador.equipe}',
                    ),
                    isThreeLine: true,
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          tooltip: 'Editar jogador',
                          icon: const Icon(Icons.edit),
                          onPressed: () {
                            _abrirFormulario(jogador: jogador);
                          },
                        ),
                        IconButton(
                          tooltip: 'Excluir jogador',
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () {
                            _confirmarExclusao(jogador);
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          _abrirFormulario();
        },
        icon: const Icon(Icons.add),
        label: const Text('Novo jogador'),
      ),
    );
  }
}

// Formulário compartilhado pelo cadastro e pela edição.
class FormularioJogadorPage extends StatefulWidget {
  final Jogador? jogador;

  const FormularioJogadorPage({super.key, this.jogador});

  @override
  State<FormularioJogadorPage> createState() => _FormularioJogadorPageState();
}

class _FormularioJogadorPageState extends State<FormularioJogadorPage> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _nomeController;
  late final TextEditingController _categoriaController;
  late final TextEditingController _equipeController;

  @override
  void initState() {
    super.initState();

    // Se recebeu um jogador, os campos começam preenchidos para edição.
    _nomeController = TextEditingController(text: widget.jogador?.nome ?? '');
    _categoriaController = TextEditingController(
      text: widget.jogador?.categoria ?? '',
    );
    _equipeController = TextEditingController(
      text: widget.jogador?.equipe ?? '',
    );
  }

  // Impede campos vazios ou preenchidos somente com espaços.
  String? _validarCampo(String? valor) {
    if (valor == null || valor.trim().isEmpty) {
      return 'Preencha este campo';
    }
    return null;
  }

  void _salvar() {
    if (_formKey.currentState!.validate()) {
      final jogador = Jogador(
        nome: _nomeController.text.trim(),
        categoria: _categoriaController.text.trim(),
        equipe: _equipeController.text.trim(),
      );

      // Devolve o registro para a tela principal.
      Navigator.pop(context, jogador);
    }
  }

  @override
  Widget build(BuildContext context) {
    final estaEditando = widget.jogador != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(estaEditando ? 'Editar jogador' : 'Cadastrar jogador'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _nomeController,
                decoration: const InputDecoration(
                  labelText: 'Jogador',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.person),
                ),
                validator: _validarCampo,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _categoriaController,
                decoration: const InputDecoration(
                  labelText: 'Categoria',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.category),
                ),
                validator: _validarCampo,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _equipeController,
                decoration: const InputDecoration(
                  labelText: 'Equipe',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.groups),
                ),
                validator: _validarCampo,
              ),
              const SizedBox(height: 24),
              ElevatedButton.icon(
                onPressed: _salvar,
                icon: const Icon(Icons.save),
                label: const Text('Salvar jogador'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.all(16),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _nomeController.dispose();
    _categoriaController.dispose();
    _equipeController.dispose();
    super.dispose();
  }
}
