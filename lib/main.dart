import 'package:flutter/material.dart';
import 'config.dart';
import 'pages/login.dart';
void main() => runApp(MaterialApp(
  debugShowCheckedModeBanner: false,
  title: nomeApp,
  theme: temaVicepoint(),
  home: const LoginPage(),
));
