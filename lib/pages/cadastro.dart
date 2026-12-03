import 'package:flutter/material.dart';
import '../models/game.dart';
import '../config.dart';

const List<String> kStatusOptions = ['backlog', 'playing', 'completed'];
const List<String> kPlatformOptions = ['PlayStation 5', 'PlayStation 4', 'Xbox Series X|S', 'Xbox One', 'Nintendo Switch', 'PC', 'PlayStation 3', 'Xbox 360', 'Nintendo Wii U', 'Nintendo 3DS', 'Mobile', 'Outro'];
const List<String> kGenreOptions = ['Ação', 'Aventura', 'RPG', 'Shooter', 'Esporte', 'Corrida', 'Luta', 'Plataforma', 'Simulação', 'Estratégia', 'Terror', 'Indie', 'Outro'];

class CadastroPage extends StatefulWidget {
  final List<Game> jogos;
  final bool Function(List<Game>) gravar;
  final Game? editar;
  const CadastroPage({super.key, required this.jogos, required this.gravar, this.editar});

  @override
  State<CadastroPage> createState() => _CadastroPageState();
}

class _CadastroPageState extends State<CadastroPage> {
  final title = TextEditingController();
  final developer = TextEditingController();
  final releaseYear = TextEditingController();
  final synopsis = TextEditingController();
  final coverPath = TextEditingController();
  final rating = TextEditingController();
  final personalReview = TextEditingController();

  final List<String> platforms = [];
  final List<String> genres = [];
  String status = 'backlog';
  bool favorite = false;

  @override
  void initState() {
    super.initState();
    final g = widget.editar;
    if (g != null) {
      title.text = g.title;
      developer.text = g.developer;
      releaseYear.text = g.releaseYear.toString();
      synopsis.text = g.synopsis ?? '';
      coverPath.text = g.coverPath ?? '';
      rating.text = g.rating?.toString() ?? '';
      status = g.status;
      favorite = g.favorite;
      personalReview.text = g.personalReview ?? '';
      platforms.addAll(g.platforms);
      genres.addAll(g.genres);
    }
  }

  void _toggleList(List<String> lista, String valor) {
    setState(() {
      if (lista.contains(valor)) lista.remove(valor);
      else lista.add(valor);
    });
  }

  void limpar() {
    title.clear(); developer.clear(); releaseYear.clear(); synopsis.clear();
    coverPath.clear(); rating.clear(); personalReview.clear();
    platforms.clear(); genres.clear();
    status = 'backlog'; favorite = false;
  }

  bool _salvar() {
    final ano = int.tryParse(releaseYear.text.trim());
    final nota = rating.text.trim().isEmpty ? null : double.tryParse(rating.text.trim().replaceAll(',', '.'));
    if (title.text.trim().isEmpty || developer.text.trim().isEmpty || ano == null) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Preencha título, desenvolvedora e ano.')));
      return false;
    }
    if (nota != null && (nota < 0 || nota > 10)) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('A nota deve ser entre 0 e 10.')));
      return false;
    }

    final id = widget.editar?.id ?? DateTime.now().millisecondsSinceEpoch.toString();
    final novo = Game(
      id: id,
      title: title.text.trim(),
      developer: developer.text.trim(),
      releaseYear: ano,
      platforms: List.from(platforms),
      genres: List.from(genres),
      synopsis: synopsis.text.trim().isEmpty ? null : synopsis.text.trim(),
      coverPath: coverPath.text.trim().isEmpty ? null : coverPath.text.trim(),
      rating: nota,
      status: status,
      favorite: favorite,
      personalReview: personalReview.text.trim().isEmpty ? null : personalReview.text.trim(),
      dateAdded: widget.editar?.dateAdded ?? DateTime.now(),
      dateCompleted: status == 'completed' && widget.editar?.dateCompleted == null ? DateTime.now() : widget.editar?.dateCompleted,
    );

    final lista = [...widget.jogos];
    if (widget.editar == null) {
      lista.add(novo);
    } else {
      final i = lista.indexWhere((g) => g.id == novo.id);
      if (i < 0) return false;
      lista[i] = novo;
    }

    if (!widget.gravar(lista)) return false;

    if (widget.editar != null) {
      Navigator.pop(context);
      return true;
    }
    limpar();
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Jogo salvo!')));
    return true;
  }

  Widget _campo(TextEditingController c, String label, {String? hint, TextInputType? keyboardType, int? maxLines}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextField(
        controller: c,
        keyboardType: keyboardType,
        maxLines: maxLines ?? 1,
        decoration: InputDecoration(labelText: label, hintText: hint),
      ),
    );
  }

  Widget _chipList(String titulo, List<String> lista, List<String> opcoes) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Padding(padding: const EdgeInsets.only(bottom: 8), child: Text(titulo, style: const TextStyle( color: hazeLilac, fontSize: 14))),
      Wrap(spacing: 8, runSpacing: 8, children: [
        for (final o in opcoes)
          FilterChip(
            label: Text(o, style: TextStyle( color: lista.contains(o) ? leonidaSand : hazeLilac)),
            selected: lista.contains(o),
            onSelected: (_) => _toggleList(lista, o),
            backgroundColor: viceCharcoal,
            checkmarkColor: leonidaSand,
            selectedColor: neonGrid,
            side: BorderSide(color: lista.contains(o) ? sunsetMagenta : neonGrid),
          ),
      ]),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return ListView(padding: const EdgeInsets.all(24), children: [
      Text(widget.editar == null ? 'Novo jogo' : 'Editar jogo', style: const TextStyle( fontSize: 32, fontWeight: FontWeight.w700, color: sunsetMagenta)),
      const SizedBox(height: 24),
      _campo(title, 'Título', hint: 'Ex: Grand Theft Auto VI'),
      _campo(developer, 'Desenvolvedora / Estúdio', hint: 'Ex: Rockstar Games'),
      _campo(releaseYear, 'Ano de lançamento', hint: 'Ex: 2025', keyboardType: TextInputType.number),
      _chipList('Plataformas', platforms, kPlatformOptions),
      const SizedBox(height: 8),
      _chipList('Gêneros', genres, kGenreOptions),
      const SizedBox(height: 8),
      _campo(synopsis, 'Sinopse', hint: 'Resumo do jogo', maxLines: 3),
      _campo(coverPath, 'Caminho da capa (URL ou asset)', hint: 'Ex: assets/images/capa.png ou https://...'),
      _campo(rating, 'Avaliação pessoal (0 a 10)', hint: 'Ex: 8.5', keyboardType: TextInputType.number),
      Padding(padding: const EdgeInsets.only(bottom: 16), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('Status de progresso', style: TextStyle( color: hazeLilac, fontSize: 14)),
        const SizedBox(height: 8),
        ...kStatusOptions.map((s) => Row(children: [
          Radio<String>(value: s, groupValue: status, activeColor: sunsetMagenta, onChanged: (v) => setState(() => status = v!)),
          Text(s.toUpperCase(), style: const TextStyle( color: leonidaSand)),
        ])),
      ])),
      Row(children: [
        Checkbox(value: favorite, activeColor: sunsetMagenta, onChanged: (v) => setState(() => favorite = v ?? false)),
        const SizedBox(width: 8),
        const Text('Favorito', style: TextStyle( color: leonidaSand)),
      ]),
      const SizedBox(height: 16),
      _campo(personalReview, 'Comentário / Review pessoal', hint: 'Sua opinião sobre o jogo', maxLines: 4),
      const SizedBox(height: 24),
      Wrap(spacing: 12, runSpacing: 12, children: [
        SizedBox(width: double.infinity, child: ElevatedButton(onPressed: _salvar, child: const Text('Salvar jogo'))),
        OutlinedButton(onPressed: limpar, child: const Text('Limpar')),
      ]),
    ]);
  }
}
