import 'package:flutter/material.dart';
import '../config.dart';
import 'painel.dart';
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  @override
  State<LoginPage> createState() => _LoginPageState();
}
class _LoginPageState extends State<LoginPage> {
  final email = TextEditingController();
  final senha = TextEditingController();
  @override
  void dispose() { email.dispose(); senha.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: midnightAsphalt,
    body: Center(child: SingleChildScrollView(child: Container(
      constraints: const BoxConstraints(maxWidth: 420),
      padding: const EdgeInsets.all(32),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Image.asset(logo, height: 120),
        const SizedBox(height: 16),
        Text(nomeApp, style: const TextStyle( fontSize: 40, fontWeight: FontWeight.w700, color: sunsetMagenta)),
        const SizedBox(height: 8),
        Text(slogan, style: const TextStyle( fontSize: 14, color: hazeLilac)),
        const SizedBox(height: 32),
        TextField(controller: email, decoration: const InputDecoration(labelText: 'E-mail')),
        const SizedBox(height: 16),
        TextField(controller: senha, obscureText: true, decoration: const InputDecoration(labelText: 'Senha')),
        const SizedBox(height: 24),
        SizedBox(width: double.infinity, child: ElevatedButton(onPressed: () {
          if (email.text.trim().isEmpty || senha.text.isEmpty) {
            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Preencha os campos.'))); return;
          }
          Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const PainelPage()));
        }, child: const Text('Entrar no Vicepoint'))),
        const SizedBox(height: 16),
        Text('Demonstração acadêmica — use dados fictícios.', style: TextStyle(fontSize: 12, color: hazeLilac.withValues(alpha: 0.7))),
      ]),
    ))),
  );
}
