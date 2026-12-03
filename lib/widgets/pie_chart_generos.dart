import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../models/game.dart';
import '../config.dart';

class PieChartGeneros extends StatelessWidget {
  final List<Game> jogos;
  const PieChartGeneros({super.key, required this.jogos});

  @override
  Widget build(BuildContext context) {
    final contagem = <String, int>{};
    for (final g in jogos) {
      for (final gen in g.genres) {
        contagem[gen] = (contagem[gen] ?? 0) + 1;
      }
    }
    if (contagem.isEmpty) {
      return const SizedBox(
        height: 200,
        child: Center(child: Text('Sem dados de gêneros', style: TextStyle(color: hazeLilac))),
      );
    }
    final entradas = contagem.entries.toList();
    final total = entradas.fold<int>(0, (s, e) => s + e.value);
    final cores = [sunsetMagenta, leonidaSunset, electricCyan, hazeLilac, neonGrid];
    return SizedBox(
      height: 260,
      child: PieChart(
        PieChartData(
          sections: entradas.asMap().entries.map((e) {
            final idx = e.key;
            final entry = e.value;
            final pct = (entry.value / total * 100).toStringAsFixed(1);
            return PieChartSectionData(
              value: entry.value.toDouble(),
              title: '$pct%',
              color: cores[idx % cores.length],
              radius: 80,
              titleStyle: const TextStyle(fontSize: 12, color: leonidaSand, fontWeight: FontWeight.w600),
            );
          }).toList(),
          centerSpaceRadius: 40,
          sectionsSpace: 4,
        ),
      ),
    );
  }
}
