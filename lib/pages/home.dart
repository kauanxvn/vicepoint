import 'package:flutter/material.dart';
import '../models/game.dart';
import '../config.dart';

class HomePage extends StatelessWidget {
  final List<Game> jogos;
  final void Function(int) abrir;
  const HomePage({super.key, required this.jogos, required this.abrir});

  @override
  Widget build(BuildContext context) {
    final concluidos = jogos.where((g) => g.status == 'completed').toList()
      ..sort((a, b) => (b.dateCompleted ?? a.dateAdded).compareTo(a.dateCompleted ?? a.dateAdded));
    final backlog = jogos.where((g) => g.status == 'backlog').length;
    final playing = jogos.where((g) => g.status == 'playing').length;
    final favoritos = jogos.where((g) => g.favorite).toList();
    final notas = jogos.where((g) => g.rating != null).map((g) => g.rating!).toList();
    final media = notas.isNotEmpty ? notas.reduce((a, b) => a + b) / notas.length : 0;
    final recentes = jogos.toList()
      ..sort((a, b) => b.dateAdded.compareTo(a.dateAdded));

    return ListView(padding: const EdgeInsets.all(24), children: [
      Image.asset('assets/images/banner.png', height: 200, fit: BoxFit.contain),
      const SizedBox(height: 24),
      Text(descricao, textAlign: TextAlign.center, style: const TextStyle( fontSize: 28, fontWeight: FontWeight.w700, color: sunsetMagenta)),
      const SizedBox(height: 8),
      Text('${jogos.length} jogos na sua coleção', textAlign: TextAlign.center, style: const TextStyle( fontSize: 16, color: hazeLilac)),
      const SizedBox(height: 32),
      Wrap(spacing: 12, runSpacing: 12, children: [
        _kpi('Total', jogos.length.toString()),
        _kpi('Zerados', concluidos.length.toString(), cor: leonidaSunset),
        _kpi('Backlog', backlog.toString(), cor: electricCyan),
        _kpi('Jogando', playing.toString()),
        _kpi('Favoritos', favoritos.length.toString(), cor: sunsetMagenta),
        _kpi('Média', media.toStringAsFixed(1), cor: sunsetMagenta),
      ]),
      const SizedBox(height: 40),
      _secao('Adicionados recentemente', recentes.take(5).map((g) => _itemJogo(g, 'Adicionado em ${_dataCurto(g.dateAdded)}')).toList()),
      const SizedBox(height: 32),
      _secao('Últimos zerados', concluidos.take(5).map((g) => _itemJogo(g, 'Zerado em ${_dataCurto(g.dateCompleted ?? g.dateAdded)}')).toList()),
      const SizedBox(height: 32),
      _secao('Favoritos em destaque', favoritos.take(5).map((g) => _itemJogo(g, 'Nota ${g.rating ?? '-'}')).toList()),
      const SizedBox(height: 40),
      Wrap(alignment: WrapAlignment.center, spacing: 16, runSpacing: 16, children: [
        _atalho('Biblioteca', Icons.library_books, 1),
        _atalho('Backlog', Icons.schedule, 2),
        _atalho('Cadastrar', Icons.add_box, 3),
        _atalho('Insights', Icons.analytics, 4),
      ]),
    ]);
  }

  Widget _kpi(String label, String valor, {Color? cor}) => Container(
    width: 120,
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(color: viceCharcoal, border: Border.all(color: neonGrid), borderRadius: BorderRadius.circular(12)),
    child: Column(children: [
      Text(valor, style: TextStyle( fontSize: 26, fontWeight: FontWeight.w700, color: cor ?? leonidaSand)),
      const SizedBox(height: 4),
      Text(label, style: const TextStyle( color: hazeLilac, fontSize: 12), textAlign: TextAlign.center),
    ]),
  );

  Widget _secao(String titulo, List<Widget> itens) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    Text(titulo, style: const TextStyle( fontSize: 20, fontWeight: FontWeight.w700, color: leonidaSand)),
    const SizedBox(height: 12),
    ...itens,
  ]);

  Widget _itemJogo(Game g, String subtitulo) => Container(
    margin: const EdgeInsets.only(bottom: 12),
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(color: viceCharcoal, border: Border.all(color: neonGrid), borderRadius: BorderRadius.circular(12)),
    child: Row(children: [
      if (g.coverPath != null)
        Image.asset(g.coverPath!, height: 48, width: 48, fit: BoxFit.cover, errorBuilder: (_, __, ___) => const Icon(Icons.image_not_supported, size: 48, color: hazeLilac))
      else
        const Icon(Icons.videogame_asset, size: 48, color: hazeLilac),
      const SizedBox(width: 12),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(g.title, style: const TextStyle( fontWeight: FontWeight.w600, color: leonidaSand, fontSize: 15)),
        Text(subtitulo, style: const TextStyle( color: hazeLilac, fontSize: 12)),
      ])),
    ]),
  );

  String _dataCurto(DateTime d) => '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year}';

  Widget _atalho(String texto, IconData icone, int indice) => SizedBox(width: 150, child: Card(
    color: viceCharcoal,
    child: InkWell(
      onTap: () => abrir(indice),
      child: Padding(padding: const EdgeInsets.all(20), child: Column(children: [
        Icon(icone, size: 36, color: sunsetMagenta),
        const SizedBox(height: 12),
        Text(texto, style: const TextStyle( fontWeight: FontWeight.w600, color: leonidaSand)),
      ])),
    ),
  ));
}
