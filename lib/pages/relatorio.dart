import 'package:flutter/material.dart';
import '../models/game.dart';
import '../config.dart';
import '../widgets/pie_chart_generos.dart';
import '../widgets/bar_chart_plataformas.dart';
import '../widgets/line_chart_zerados_mes.dart';
import '../widgets/bar_chart_notas.dart';

class RelatorioPage extends StatelessWidget {
  final List<Game> jogos;
  const RelatorioPage({super.key, required this.jogos});

  @override
  Widget build(BuildContext context) {
    final concluidos = jogos.where((g) => g.status == 'completed').length;
    final backlog = jogos.where((g) => g.status == 'backlog').length;
    final playing = jogos.where((g) => g.status == 'playing').length;
    final favoritos = jogos.where((g) => g.favorite).length;
    final notas = jogos.where((g) => g.rating != null).map((g) => g.rating!).toList();
    final media = notas.isNotEmpty ? notas.reduce((a, b) => a + b) / notas.length : 0;

    return ListView(padding: const EdgeInsets.all(24), children: [
      Text('Gaming Insights', style: const TextStyle( fontSize: 32, fontWeight: FontWeight.w700, color: sunsetMagenta)),
      const SizedBox(height: 24),
      Wrap(spacing: 12, runSpacing: 12, children: [
        _kpi('Total de jogos', jogos.length.toString()),
        _kpi('Zerados', concluidos.toString(), cor: leonidaSunset),
        _kpi('Backlog', backlog.toString(), cor: electricCyan),
        _kpi('Jogando', playing.toString()),
        _kpi('Favoritos', favoritos.toString(), cor: sunsetMagenta),
        _kpi('Média de notas', media.toStringAsFixed(1), cor: sunsetMagenta),
      ]),
      const SizedBox(height: 32),
      _secao('Jogos zerados por mês', LineChartZeradosMes(jogos: jogos)),
      const SizedBox(height: 32),
      _secao('Gêneros mais frequentes', PieChartGeneros(jogos: jogos)),
      const SizedBox(height: 32),
      _secao('Plataformas na coleção', BarChartPlataformas(jogos: jogos)),
      const SizedBox(height: 32),
      _secao('Distribuição das notas', BarChartNotas(jogos: jogos)),
    ]);
  }

  Widget _secao(String titulo, Widget grafico) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    Text(titulo, style: const TextStyle( fontSize: 20, fontWeight: FontWeight.w700, color: leonidaSand)),
    const SizedBox(height: 16),
    Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: viceCharcoal, border: Border.all(color: neonGrid), borderRadius: BorderRadius.circular(16)),
      child: grafico,
    ),
  ]);

  Widget _kpi(String label, String valor, {Color? cor}) => Container(
    width: 150,
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(color: viceCharcoal, border: Border.all(color: neonGrid), borderRadius: BorderRadius.circular(12)),
    child: Column(children: [
      Text(valor, style: TextStyle( fontSize: 28, fontWeight: FontWeight.w700, color: cor ?? leonidaSand)),
      const SizedBox(height: 4),
      Text(label, style: const TextStyle( color: hazeLilac, fontSize: 13), textAlign: TextAlign.center),
    ]),
  );
}
