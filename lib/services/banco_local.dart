import 'dart:convert';
import 'dart:js_interop';
import '../models/game.dart';

@JS('localStorage')
external Armazenamento get armazenamento;

extension type Armazenamento(JSObject _) implements JSObject {
  external JSString? getItem(JSString chave);
  external void setItem(JSString chave, JSString valor);
}

class BancoLocal {
  static const chave = 'vicepoint_games_v1';
  static List<Game> carregar() {
    final texto = armazenamento.getItem(chave.toJS);
    if (texto == null) return [];
    final lista = jsonDecode(texto.toDart) as List;
    return lista.map((m) => Game.fromMap(Map<String, dynamic>.from(m))).toList();
  }
  static void salvar(List<Game> jogos) {
    final json = jsonEncode(jogos.map((g) => g.toMap()).toList());
    armazenamento.setItem(chave.toJS, json.toJS);
  }
}
