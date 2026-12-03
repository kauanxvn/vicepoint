import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../models/game.dart';
import '../config.dart';

class BarChartNotas extends StatelessWidget {
  final List<Game> jogos;
  const BarChartNotas({super.key, required this.jogos});

  @override
  Widget build(BuildContext context) {
    final contagem = List.filled(11, 0);
    for (final g in jogos) {
      if (g.rating != null) {
        final idx = g.rating!.round();
        if (idx >= 0 && idx <= 10) contagem[idx]++;
      }
    }
    if (contagem.fold<int>(0, (a, b) => a + b) == 0) {
      return const SizedBox(
        height: 200,
        child: Center(child: Text('Sem avaliações', style: TextStyle(color: hazeLilac))),
      );
    }
    final max = contagem.reduce((a, b) => a > b ? a : b).toDouble();
    return SizedBox(
      height: 200,
      child: BarChart(
        BarChartData(
          maxY: max + 1,
          barGroups: List.generate(11, (i) => BarChartGroupData(
            x: i,
            barRods: [BarChartRodData(toY: contagem[i].toDouble(), color: i == 10 ? sunsetMagenta : neonGrid, width: 14)],
          )),
        ),
      ),
    );
  }
}
