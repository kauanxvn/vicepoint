import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../models/game.dart';
import '../config.dart';

class LineChartZeradosMes extends StatelessWidget {
  final List<Game> jogos;
  const LineChartZeradosMes({super.key, required this.jogos});

  @override
  Widget build(BuildContext context) {
    final porMes = <int, int>{};
    for (final g in jogos) {
      if (g.status == 'completed' && g.dateCompleted != null) {
        final chave = g.dateCompleted!.year * 100 + g.dateCompleted!.month;
        porMes[chave] = (porMes[chave] ?? 0) + 1;
      }
    }
    if (porMes.isEmpty) {
      return const SizedBox(
        height: 200,
        child: Center(child: Text('Sem jogos zerados', style: TextStyle(color: hazeLilac))),
      );
    }
    final chaves = porMes.keys.toList()..sort();
    final max = chaves.map((k) => porMes[k]!).reduce((a, b) => a > b ? a : b).toDouble();
    return SizedBox(
      height: 200,
      child: LineChart(
        LineChartData(
          gridData: FlGridData(show: true, drawHorizontalLine: true, getDrawingHorizontalLine: (value) => const FlLine(color: neonGrid, strokeWidth: 1)),
          titlesData: FlTitlesData(
            bottomTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, getTitlesWidget: (valor, meta) {
              final idx = valor.toInt();
              if (idx < 0 || idx >= chaves.length) return const Text('');
              final chave = chaves[idx];
              final mes = chave % 100;
              return Text('$mes', style: const TextStyle( fontSize: 10, color: hazeLilac));
            })),
            leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          ),
          borderData: FlBorderData(show: false),
          lineBarsData: [
            LineChartBarData(
              spots: chaves.asMap().entries.map((e) => FlSpot(e.key.toDouble(), porMes[chaves[e.key]]!.toDouble())).toList(),
              isCurved: true,
              color: sunsetMagenta,
              barWidth: 3,
              dotData: FlDotData(show: true, getDotPainter: (p, c, k, i) => FlDotCirclePainter(radius: 4, color: sunsetMagenta, strokeWidth: 1, strokeColor: leonidaSand)),
              belowBarData: BarAreaData(show: true, color: sunsetMagenta.withValues(alpha: 0.15)),
            ),
          ],
          minX: 0,
          maxX: (chaves.length - 1).toDouble(),
          maxY: max + 1,
        ),
      ),
    );
  }
}
