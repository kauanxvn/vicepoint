import 'package:flutter/material.dart';
import '../config.dart';
import '../models/game.dart';
import '../services/banco_local.dart';
import 'home.dart';
import 'cadastro.dart';
import 'consulta.dart';
import 'loja.dart';
import 'relatorio.dart';
import 'sobre.dart';
import 'login.dart';
// Centraliza a lista para todas as páginas enxergarem os mesmos dados.
class PainelPage extends StatefulWidget {
  const PainelPage({super.key});
  @override
  State<PainelPage> createState() => _PainelPageState();
}
class _PainelPageState extends State<PainelPage> {
  List<Game> jogos = [];
  int pagina = 0;
  String? erro;
  @override
  void initState() {
    super.initState();
    try { jogos = BancoLocal.carregar(); } catch (_) { erro = 'Não foi possível ler os dados locais.'; }
  }
  bool gravar(List<Game> lista) {
    if (erro != null) return false;
    try { BancoLocal.salvar(lista); setState(() => jogos = lista); return true; }
    catch (_) { ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Falha ao salvar no navegador.'))); return false; }
  }
  @override
  Widget build(BuildContext context) {
    final telas = <Widget>[
      HomePage(jogos: jogos, abrir: (i) => setState(() => pagina = i)),
      CadastroPage(jogos: jogos, gravar: gravar),
      ConsultaPage(jogos: jogos, gravar: gravar),
      LojaPage(jogos: jogos),
      RelatorioPage(jogos: jogos),
      const SobrePage(),
    ];
    final nomes = ['Visão Geral', 'Cadastro', 'Biblioteca', 'Backlog', 'Insights', 'Sobre'];
    final icones = [Icons.dashboard, Icons.add_box, Icons.library_books, Icons.schedule, Icons.analytics, Icons.info];
    return Scaffold(
      backgroundColor: midnightAsphalt,
      appBar: AppBar(
        title: Text('$nomeApp • ${nomes[pagina]}', style: const TextStyle( fontWeight: FontWeight.w700)),
        backgroundColor: viceCharcoal,
        foregroundColor: leonidaSand,
        elevation: 0,
        iconTheme: IconThemeData(color: sunsetMagenta),
      ),
      drawer: Drawer(
        backgroundColor: viceCharcoal,
        child: ListView(children: [
          DrawerHeader(
            decoration: const BoxDecoration(color: viceCharcoal),
            child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
              Image.asset(logo, height: 80),
              const SizedBox(height: 8),
              Text(nomeApp, style: const TextStyle( fontSize: 20, fontWeight: FontWeight.w700, color: sunsetMagenta)),
            ]),
          ),
          for (int i = 0; i < nomes.length; i++) ListTile(
            leading: Icon(icones[i], color: pagina == i ? sunsetMagenta : hazeLilac),
            title: Text(nomes[i], style: TextStyle(color: pagina == i ? leonidaSand : hazeLilac)),
            selected: pagina == i,
            tileColor: pagina == i ? neonGrid : null,
            onTap: () { Navigator.pop(context); setState(() => pagina = i); },
          ),
          const Divider(color: neonGrid),
          ListTile(leading: const Icon(Icons.logout, color: hazeLilac), title: const Text('Sair', style: TextStyle(color: hazeLilac)), onTap: () {
            Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_) => const LoginPage()), (_) => false);
          }),
        ])),
      body: erro != null ? Center(child: Text(erro!, style: const TextStyle(color: leonidaSand))) : telas[pagina],
    );
  }
}
