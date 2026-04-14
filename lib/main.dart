import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Pagina_principal(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class Pagina_principal extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        title: Text('Currículo', style: TextStyle(color: Colors.white)),
        centerTitle: true,
      ),

      body: Center(
        child: ListView(
          padding: EdgeInsets.fromLTRB(50, 35, 50, 0),
          children: [
            SizedBox(
              height: 200,
              width: 200,
              child: FittedBox(
                fit: BoxFit.contain,
                child: CircleAvatar(
                  radius: 80,
                  backgroundImage: AssetImage('images/charmander_headset.jpg'),
                ),
              ),
            ),

            SizedBox(height: 20),

            Text(
              'Gabriel Jappe',
              style: TextStyle(fontSize: 35, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),

            SizedBox(height: 50),

            // onPressed: () {
            //   Navigator.push(
            //     context, MaterialPageRoute(builder: (context) => Projetos()));
            // },
            // onPressed: () {
            //   Navigator.push(
            //     context, MaterialPageRoute(builder: (context) => Escolaridade()));
            // },
            // onPressed: () {
            //   Navigator.push(
            //     context, MaterialPageRoute(builder: (context) => Recomendacoes()));
            // },
            Card(
              elevation: 10,
              child: Padding(
                padding: EdgeInsets.fromLTRB(50, 35, 50, 35),
                child: Column(
                  children: [
                    Text('Escolaridade', style: TextStyle(fontSize: 25)),
                    SizedBox(height: 10),
                    Icon(size: 150, Icons.school),
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        elevation: 0,
                        shape: CircleBorder(),
                      ),
                      iconAlignment: IconAlignment.end, // centralizar
                      label: Text(""),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => Escolaridade(),
                          ),
                        );
                      },
                      icon: Icon(Icons.arrow_forward_rounded, size: 40),
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 30),

            Card(
              elevation: 10,
              child: Padding(
                padding: EdgeInsets.fromLTRB(50, 35, 50, 35),
                child: Column(
                  children: [
                    Text('Projetos', style: TextStyle(fontSize: 25)),
                    SizedBox(height: 10),
                    Icon(size: 150, Icons.workspaces),
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        elevation: 0,
                        shape: CircleBorder(),
                      ),
                      iconAlignment: IconAlignment.end, // centralizar
                      label: Text(""),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => Projetos()),
                        );
                      },
                      icon: Icon(Icons.arrow_forward_rounded, size: 40),
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 30),

            Card(
              elevation: 10,
              child: Padding(
                padding: EdgeInsets.fromLTRB(50, 35, 50, 35),
                child: Column(
                  children: [
                    Text('Recomendações', style: TextStyle(fontSize: 25)),
                    SizedBox(height: 10),
                    Icon(size: 150, Icons.mark_unread_chat_alt),
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        elevation: 0,
                        shape: CircleBorder(),
                      ),
                      iconAlignment: IconAlignment.end, // centralizar
                      label: Text(""),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => Recomendacoes(),
                          ),
                        );
                      },
                      icon: Icon(Icons.arrow_forward_rounded, size: 40),
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 30),
          ],
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => cadastrar_info()),
          );
        },
        child: Icon(Icons.add),
      ),
    );
  }
}

class Escolaridade extends StatefulWidget {
  @override
  State<Escolaridade> createState() => _EscolaridadeState();
}

class _EscolaridadeState extends State<Escolaridade> {
  static List<String> escolaridade = [
    'Ensino Fundamental - EEB Deodoro',
    'Ensino Médio - IFC Concórdia',
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        title: Text('Escolaridade', style: TextStyle(color: Colors.white)),
        centerTitle: true,
      ),
      body: Center(
        child: ListView.separated(
          padding: EdgeInsets.fromLTRB(30, 20, 30, 20),
          itemCount: escolaridade.length,
          itemBuilder: (context, index) {
            return ListTile(title: Text(escolaridade[index]));
          },
          separatorBuilder: (BuildContext context, int index) =>
              const Divider(),
        ),
      ),
    );
  }
}

class Projetos extends StatefulWidget {
  @override
  State<Projetos> createState() => _ProjetosState();
}

class _ProjetosState extends State<Projetos> {
  static List<String> projetos = [
    'LabSep - PiShield',
    'AWS Skill Builder - Aulas',
    'Ambulatório da Dor - Termo de confidencialidade',
    'Poder da Automação Agrícola com Operações Robóticas'
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        title: Text('Projetos', style: TextStyle(color: Colors.white)),
        centerTitle: true,
      ),
      body: Center(
        child: ListView.separated(
          padding: EdgeInsets.fromLTRB(30, 20, 30, 20),
          itemCount: projetos.length,
          itemBuilder: (context, index) {
            return ListTile(title: Text(projetos[index]));
          },
          separatorBuilder: (BuildContext context, int index) =>
              const Divider(),
        ),
      ),
    );
  }
}

class Recomendacoes extends StatefulWidget {
  @override
  State<Recomendacoes> createState() => _RecomendacoesState();
}

class _RecomendacoesState extends State<Recomendacoes> {
  static List<String> recomendacoes = [
    'Heitor Scalco Neto: Meu melhor aluno!',
    'Ronaldo José Jappe: Cara mais brilhante do IFC (depois de mim)',
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        title: Text('recomendacoes', style: TextStyle(color: Colors.white)),
        centerTitle: true,
      ),
      body: Center(
        child: ListView.separated(
          padding: EdgeInsets.fromLTRB(30, 20, 30, 20),
          itemCount: recomendacoes.length,
          itemBuilder: (context, index) {
            return ListTile(title: Text(recomendacoes[index]));
          },
          separatorBuilder: (BuildContext context, int index) =>
              const Divider(),
        ),
      ),
    );
  }
}

class cadastrar_info extends StatefulWidget {
  const cadastrar_info({super.key});

  @override
  State<cadastrar_info> createState() => _cadastrar_infoState();
}

class _cadastrar_infoState extends State<cadastrar_info> {
  String infoselecionada = 'Escolaridade';
  final TextEditingController _textController = TextEditingController();
  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        title: Text(
          'Cadastrar Informações',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: Center(
        child: ListView(
          padding: EdgeInsets.fromLTRB(30, 17, 30, 16),
          children: [
            SizedBox(height: 20),
            SegmentedButton<String>(
              segments: const [
                ButtonSegment<String>(
                  value: 'Escolaridade',
                  label: Text('Escolaridade'),
                  icon: Icon(Icons.school),
                ),
                ButtonSegment<String>(
                  value: 'Projetos',
                  label: Text('Projetos'),
                  icon: Icon(Icons.work),
                ),
                ButtonSegment<String>(
                  value: 'Recomendações',
                  label: Text('Recomend.'),
                  icon: Icon(Icons.mark_unread_chat_alt),
                ),
              ],
              selected: {infoselecionada},
              onSelectionChanged: (Set<String> novaSelecao) {
                setState(() {
                  infoselecionada = novaSelecao.first;
                });
              },
            ),
            SizedBox(height: 20),
            TextField(
              controller: _textController,
              decoration: InputDecoration(
                hintText: 'Descreva a nova informação...',
                border: UnderlineInputBorder(),
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 12,
                ),
              ),
            ),
            SizedBox(height: 30),
            ElevatedButton(
              onPressed: () async {
                if (infoselecionada == 'Escolaridade') {
                  _EscolaridadeState.escolaridade.add(_textController.text);
                  _textController.clear();
                } else if (infoselecionada == 'Projetos') {
                  _ProjetosState.projetos.add(_textController.text);
                  _textController.clear();
                } else if (infoselecionada == 'Recomendações') {
                  _RecomendacoesState.recomendacoes.add(_textController.text);
                  _textController.clear();
                }

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: const Row(
                      children: [
                        Icon(Icons.check_circle, color: Colors.white),
                        SizedBox(width: 8),
                        Text('Informação cadastrada com sucesso!'),
                      ],
                    ),
                    backgroundColor: Colors.green,
                    behavior: SnackBarBehavior
                        .floating, // Faz o SnackBar "flutuar" sobre o conteúdo
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    duration: const Duration(seconds: 2),
                  ),
                );
                await Future.delayed(const Duration(seconds: 1));
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                foregroundColor: Colors.white,
                textStyle: TextStyle(fontSize: 18),
                shape: StadiumBorder(),
                minimumSize: Size(20, 50),
                maximumSize: Size(20, 50),
              ),
              child: Text('Adicionar'),
            ),
          ],
        ),
      ),
    );
  }
}
