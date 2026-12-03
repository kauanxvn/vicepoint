import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../models/game.dart';
import '../config.dart';

class BarChartPlataformas extends StatelessWidget {
  final List<Game> jogos;
  const BarChartPlataformas({super.key, required this.jogos});

  @override
  Widget build(BuildContext context) {
    final contagem = <String, int>{};
    for (final g in jogos) {
      for (final p in g.platforms) {
        contagem[p] = (contagem[p] ?? 0) + 1;
      }
    }
    if (contagem.isEmpty) {
      return const SizedBox(
        height: 200,
        child: Center(child: Text('Sem dados de plataformas', style: TextStyle(color: hazeLilac))),
      );
    }
    final entradas = contagem.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    final max = entradas.first.value.toDouble();
    return SizedBox(
      height: 260,
      child: BarChart(
        BarChartData(
          maxY: max + 1,
          barGroups: entradas.asMap().entries.map((e) {
            final idx = e.key;
            final entry = e.value;
            return BarChartGroupData(
              x: idx,
              barRods: [
                BarChartRodData(toY: entry.value.toDouble(), color: sunsetMagenta, width: 16),
              ],
            );
          }).toList(),
        ),
      ),
    );
  }
}
