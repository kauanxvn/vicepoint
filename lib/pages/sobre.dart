import 'package:flutter/material.dart';
import '../config.dart';
class SobrePage extends StatelessWidget {
  const SobrePage({super.key});
  @override
  Widget build(BuildContext context) => Center(child: Padding(padding: const EdgeInsets.all(32), child: Column(mainAxisSize: MainAxisSize.min, children: [
    Image.asset(logo, height: 120),
    const SizedBox(height: 16),
    Text(nomeApp, style: const TextStyle( fontSize: 36, fontWeight: FontWeight.w700, color: sunsetMagenta)),
    const SizedBox(height: 8),
    Text(slogan, style: const TextStyle( fontSize: 16, color: hazeLilac)),
    const SizedBox(height: 24),
    Text(descricao, style: const TextStyle( fontSize: 16, color: leonidaSand)),
    const SizedBox(height: 32),
    Text('Desenvolvedores: coloque os nomes aqui.', style: const TextStyle( color: hazeLilac)),
    Text('Projeto acadêmico • 2026', style: const TextStyle( color: hazeLilac)),
    Text('Arquivo pessoal de videogames com dados locais.', style: const TextStyle( color: hazeLilac)),
  ])));
}
