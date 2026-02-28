import 'package:flutter/material.dart';
import 'package:teste/model/tarefa.dart';
import 'package:teste/widgets/conteudo_form_dialog.dart';

class ListaTarefasPage extends StatefulWidget {
  const ListaTarefasPage({super.key});

  @override
  _ListaTarefasPageState createState() => _ListaTarefasPageState();
}

class _ListaTarefasPageState extends State<ListaTarefasPage> {
  final _tarefas = <Tarefa>[
    Tarefa(id: 1, descricao: 'Fazer atividade avaliativa 1', prazo: DateTime.now().add(const Duration(days: 5))),
  ];

  var ultimoId = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _criarAppBar(),
      body: _criarBody(),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _abrirForm(),
        tooltip: 'Nova Tarefa',
        child: const Icon(Icons.add),
      ),
    );
  }

  AppBar _criarAppBar() {
    return AppBar(
      title: const Text('Tarefas'),
      actions: [
        IconButton(
          onPressed: () => _abrirForm(),
          icon: const Icon(Icons.list),
        ),
      ],
    );
  }

  Widget _criarBody() {
    if (_tarefas.isEmpty) {
      return const Center(
        child: Text(
          'Nenhuma tarefa encontrada!!!',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      );
    }
    return ListView.separated(
      itemCount: _tarefas.length,
      itemBuilder: (BuildContext context, int index) {
        final tarefa = _tarefas[index];
        return ListTile(
          title: Text('${tarefa.id} - ${tarefa.descricao}'),
          subtitle: Text('Prazo: ${tarefa.prazoFormatado}'),
        );
      },
      separatorBuilder: (BuildContext context, int index) => const Divider(),
    );
  }

  void _abrirForm({Tarefa? tarefaAtual, int? indice}) {
    // Cria uma GlobalKey para acessar o estado do ConteudoFormDialog
    final GlobalKey<ConteudoFormDialogState> key = GlobalKey<ConteudoFormDialogState>();

    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: Text(tarefaAtual == null ? 'Nova Tarefa' : 'Alterar a tarefa: ${tarefaAtual.id}'),
          content: ConteudoFormDialog(key: key, tarefaAtual: tarefaAtual),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: const Text('Cancelar'),
            ),
            TextButton(
              onPressed: () {
                final state = key.currentState;
                if (state != null && state.dadosValidados()) {
                  final novaTarefa = state.novaTarefa;
                  setState(() {
                    if (indice == null) {
                      novaTarefa.id = ++ultimoId;
                      _tarefas.add(novaTarefa);
                    } else {
                      _tarefas[indice] = novaTarefa;
                    }
                  });
                  Navigator.of(dialogContext).pop();
                }
              },
              child: const Text('Salvar'),
            ),
          ],
        );
      },
    );
  }
}
