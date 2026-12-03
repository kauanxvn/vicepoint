import 'package:flutter/material.dart';
import '../models/game.dart';
import '../config.dart';

class LojaPage extends StatefulWidget {
  final List<Game> jogos;
  const LojaPage({super.key, required this.jogos});

  @override
  State<LojaPage> createState() => _LojaPageState();
}

class _LojaPageState extends State<LojaPage> {
  List<Game> get backlog => widget.jogos.where((g) => g.status == 'backlog').toList();

  @override
  Widget build(BuildContext context) {
    return ListView(padding: const EdgeInsets.all(24), children: [
      Text('Backlog', style: const TextStyle( fontSize: 32, fontWeight: FontWeight.w700, color: sunsetMagenta)),
      const SizedBox(height: 24),
      Text('${backlog.length} jogo${backlog.length != 1 ? 's' : ''} pendente${backlog.length != 1 ? 's' : ''}', style: const TextStyle( color: hazeLilac, fontSize: 16)),
      const SizedBox(height: 20),
      if (backlog.isEmpty) const Center(child: Text('Seu backlog está vazio.', style: TextStyle(color: hazeLilac))),
      for (final g in backlog) Card(
        margin: const EdgeInsets.only(bottom: 12),
        child: ListTile(
          title: Text(g.title, style: const TextStyle( fontWeight: FontWeight.w600, color: leonidaSand)),
          subtitle: Text('${g.developer} • ${g.releaseYear}', style: const TextStyle( color: hazeLilac)),
          trailing: Text(g.dateAdded.toString().substring(0, 10), style: const TextStyle( color: hazeLilac, fontSize: 12)),
        ),
      ),
    ]);
  }
}
