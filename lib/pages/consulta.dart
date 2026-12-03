import 'package:flutter/material.dart';
import '../models/game.dart';
import '../config.dart';
import 'cadastro.dart';

const List<String> kStatusOptions = ['backlog', 'playing', 'completed'];

class ConsultaPage extends StatefulWidget {
  final List<Game> jogos;
  final bool Function(List<Game>) gravar;
  const ConsultaPage({super.key, required this.jogos, required this.gravar});

  @override
  State<ConsultaPage> createState() => _ConsultaPageState();
}

class _ConsultaPageState extends State<ConsultaPage> {
  String busca = '';
  String? filtroStatus;
  String? filtroGenero;
  String? filtroPlataforma;
  String ordenarPor = 'titulo'; // titulo, ano, data, nota

  List<Game> get filtrados {
    var lista = widget.jogos.where((g) {
      if (busca.isNotEmpty && !g.title.toLowerCase().contains(busca.toLowerCase())) return false;
      if (filtroStatus != null && g.status != filtroStatus) return false;
      if (filtroGenero != null && !g.genres.contains(filtroGenero!)) return false;
      if (filtroPlataforma != null && !g.platforms.contains(filtroPlataforma!)) return false;
      return true;
    }).toList();

    lista.sort((a, b) {
      switch (ordenarPor) {
        case 'ano':
          return a.releaseYear.compareTo(b.releaseYear);
        case 'data':
          return a.dateAdded.compareTo(b.dateAdded);
        case 'nota':
          return (b.rating ?? 0).compareTo(a.rating ?? 0);
        default:
          return a.title.toLowerCase().compareTo(b.title.toLowerCase());
      }
    });
    return lista;
  }

  @override
  Widget build(BuildContext context) {
    return ListView(padding: const EdgeInsets.all(24), children: [
      Text('Biblioteca', style: const TextStyle( fontSize: 32, fontWeight: FontWeight.w700, color: sunsetMagenta)),
      const SizedBox(height: 24),
      _campoBusca(),
      const SizedBox(height: 20),
      _filtros(),
      const SizedBox(height: 24),
      _ordenacao(),
      const SizedBox(height: 24),
      Text('${filtrados.length} jogo${filtrados.length != 1 ? 's' : ''}', style: const TextStyle( color: hazeLilac, fontSize: 16)),
      const SizedBox(height: 16),
      if (filtrados.isEmpty) const Center(child: Text('Nenhum jogo encontrado.', style: TextStyle(color: hazeLilac))),
      for (final g in filtrados) _cardJogo(g),
    ]);
  }

  Widget _campoBusca() => TextField(
    onChanged: (v) => setState(() => busca = v),
    decoration: const InputDecoration(labelText: 'Pesquisar por título', prefixIcon: Icon(Icons.search)),
  );

  Widget _filtros() => Wrap(spacing: 12, runSpacing: 12, children: [
    DropdownButton<String?>(
      value: filtroStatus,
      hint: const Text('Status'),
      isExpanded: false,
      items: kStatusOptions.map((s) => DropdownMenuItem<String?>(value: s, child: Text(s.toUpperCase()))).toList(),
      onChanged: (v) => setState(() => filtroStatus = v),
    ),
    const SizedBox(width: 8),
    DropdownButton<String?>(
      value: filtroGenero,
      hint: const Text('Gênero'),
      isExpanded: false,
      items: const ['Ação', 'Aventura', 'RPG', 'Shooter', 'Esporte', 'Corrida', 'Luta', 'Plataforma', 'Simulação', 'Estratégia', 'Terror', 'Indie', 'Outro']
          .map((g) => DropdownMenuItem<String?>(value: g, child: Text(g))).toList(),
      onChanged: (v) => setState(() => filtroGenero = v),
    ),
    const SizedBox(width: 8),
    DropdownButton<String?>(
      value: filtroPlataforma,
      hint: const Text('Plataforma'),
      isExpanded: false,
      items: const ['PlayStation 5', 'PlayStation 4', 'Xbox Series X|S', 'Xbox One', 'Nintendo Switch', 'PC', 'PlayStation 3', 'Xbox 360', 'Nintendo Wii U', 'Nintendo 3DS', 'Mobile', 'Outro']
          .map((p) => DropdownMenuItem<String?>(value: p, child: Text(p))).toList(),
      onChanged: (v) => setState(() => filtroPlataforma = v),
    ),
  ]);

  Widget _ordenacao() => Row(children: [
    const Text('Ordenar por:', style: TextStyle( color: hazeLilac, fontSize: 14)),
    const SizedBox(width: 8),
    DropdownButton<String>(
      value: ordenarPor,
      items: const [
        DropdownMenuItem(value: 'titulo', child: Text('Título')),
        DropdownMenuItem(value: 'ano', child: Text('Ano')),
        DropdownMenuItem(value: 'data', child: Text('Data inclusão')),
        DropdownMenuItem(value: 'nota', child: Text('Nota')),
      ],
      onChanged: (v) => setState(() => ordenarPor = v!),
    ),
  ]);

  Widget _cardJogo(Game g) => Card(
    margin: const EdgeInsets.only(bottom: 16),
    child: InkWell(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => Scaffold(
        appBar: AppBar(title: Text(g.title)),
        body: Padding(padding: const EdgeInsets.all(24), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(g.title, style: const TextStyle( fontSize: 28, fontWeight: FontWeight.w700, color: sunsetMagenta)),
          const SizedBox(height: 16),
          Text('Desenvolvedora: ${g.developer}', style: const TextStyle( color: leonidaSand)),
          Text('Ano: ${g.releaseYear}', style: const TextStyle( color: leonidaSand)),
          Text('Plataformas: ${g.platforms.join(', ')}', style: const TextStyle( color: leonidaSand)),
          Text('Gêneros: ${g.genres.join(', ')}', style: const TextStyle( color: leonidaSand)),
          Text('Status: ${g.status.toUpperCase()}', style: const TextStyle( color: leonidaSand)),
          Text('Avaliação: ${g.rating ?? 'Não avaliado'}', style: const TextStyle( color: leonidaSand)),
          if (g.synopsis != null) ...[
            const SizedBox(height: 16),
            const Text('Sinopse', style: TextStyle( color: hazeLilac, fontSize: 14)),
            Text(g.synopsis!, style: const TextStyle( color: leonidaSand)),
          ],
          if (g.personalReview != null) ...[
            const SizedBox(height: 16),
            const Text('Review pessoal', style: TextStyle( color: hazeLilac, fontSize: 14)),
            Text(g.personalReview!, style: const TextStyle( color: leonidaSand)),
          ],
        ])),
      ))),
      child: Padding(padding: const EdgeInsets.all(16), child: Row(children: [
        if (g.coverPath != null)
          Image.asset(g.coverPath!, height: 60, width: 60, fit: BoxFit.cover, errorBuilder: (_, __, ___) => const Icon(Icons.image_not_supported, size: 60)),
        if (g.coverPath == null) const Icon(Icons.sports_esports, size: 60, color: hazeLilac),
        const SizedBox(width: 16),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(g.title, style: const TextStyle( fontWeight: FontWeight.w600, color: leonidaSand, fontSize: 18)),
          Text('${g.developer} • ${g.releaseYear}', style: const TextStyle( color: hazeLilac, fontSize: 14)),
          Text(g.status.toUpperCase(), style: TextStyle( fontSize: 12, color: sunsetMagenta, fontWeight: FontWeight.w600)),
        ])),
        Row(mainAxisSize: MainAxisSize.min, children: [
          IconButton(icon: const Icon(Icons.edit, color: sunsetMagenta), tooltip: 'Editar', onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => CadastroPage(jogos: widget.jogos, gravar: widget.gravar, editar: g)))),
          IconButton(icon: const Icon(Icons.delete, color: hazeLilac), tooltip: 'Excluir', onPressed: () async {
            final sim = await showDialog<bool>(context: context, builder: (ctx) => AlertDialog(
              title: const Text('Excluir jogo?'),
              content: Text('Deseja excluir "${g.title}"?'),
              actions: [
                TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancelar')),
                TextButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Excluir')),
              ],
            ));
            if (sim == true && mounted) widget.gravar(widget.jogos.where((item) => item.id != g.id).toList());
          }),
        ]),
      ])),
    ),
  );
}
