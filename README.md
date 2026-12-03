# VICEPOINT.

Seu arquivo pessoal de videogames com identidade neon-tropical inspirada em Vice City / Leonida (GTA VI).

> **Slogan:** *Every mission leaves a trace.*  
> **Posicionamento:** *Your Personal Vice-Inspired Game Archive.*

## Sobre o projeto

O VICEPOINT é um catálogo pessoal de videogames desenvolvido em Flutter Web com Dart. Permite cadastrar jogos, registrar avaliações e análises pessoais, organizar um backlog e acompanhar estatísticas da coleção.

Desenvolvido a partir de um template Flutter fornecido pelo professor, adaptado para o segmento de arquivo pessoal de games.

## Funcionalidades

- **Visão Geral (Dashboard):** KPIs de total, zerados, backlog, jogando, favoritos e média de notas; destaques de jogos recentes, últimos zerados e favoritos.
- **Biblioteca:** grade de capas, busca por título, filtros por gênero, plataforma, ano, status e nota; ordenação por título, ano, data de inclusão ou nota; cadastro, edição e exclusão de jogos.
- **Backlog:** lista de jogos pendentes (filtrada da mesma coleção da biblioteca).
- **Gaming Insights:** gráficos reais derivados dos dados cadastrados (jogos zerados por mês, gêneros mais frequentes, plataformas, distribuição de notas).
- **Persistência:** dados salvos no `localStorage` do navegador (Chrome/Edge), sobrevivem a atualização de página.

## Tecnologias

- Flutter Web + Dart
- Material 3 (dark mode)
- `fl_chart` para gráficos
- `dart:js_interop` para acesso ao `localStorage`
- Fontes: Manrope e Oswald

## Identidade visual

- **Tema:** neo-noir tropical, dark mode
- **Cores:** Midnight Asphalt (`#0F0C15`), Vice Charcoal (`#1B1626`), Leonida Sand (`#F5F1EB`), Haze Lilac (`#A39BA8`), Neon Grid (`#322942`), Sunset Magenta (`#FF3B8D`)
- **Fontes:** Manrope (interface) e Oswald (títulos)

## Critérios acadêmicos

| Critério | Descrição | Status |
|---|---|---|
| C01 | Execução no Chrome ou Edge | Flutter Web |
| C02 | Adaptação da interface ao segmento | Tema neon-tropical VICEPOINT |
| C03 | Organização dos arquivos | Pastas models/, services/, widgets/, pages/ |
| C04 | Navegação funcional | Drawer entre Visão Geral, Biblioteca, Backlog, Insights, Sobre |
| C05 | Personalização de cores, imagens, logo e fontes | Paleta definida, wordmark, Manrope/Oswald |
| C06 | Formulário associado à classe de dados | cadastro.dart mapeia para Game |
| C07 | Cadastro e consulta | Biblioteca com CRUD completo |
| C08 | Alteração e exclusão | Editar e excluir jogos |
| C09 | Persistência após atualizar navegador | localStorage via banco_local.dart |
| C10 | Relatório coerente com os dados | Gaming Insights com gráficos reais |
| C11 | Identificação das tarefas e contribuições | Veja abaixo |
| C12 | Capacidade de explicar o código e decisões | Código comentado e organizado |
| D01 | Funcionalidade adicional | Favoritos, backlog, gráficos |
| D02 | Responsividade e usabilidade | Layout adaptável (desktop/tablet/mobile) |
| D03 | Filtros e indicadores no relatório | Filtros na biblioteca + gráficos |
| D04 | Geração e teste da versão Web | `flutter build web` |

## Contribuições individuais

Preencher com os nomes e responsabilidades de cada integrante da equipe.

## Como executar

```bash
flutter pub get
flutter run -d chrome
```

## Build para Web

```bash
flutter build web
```

A pasta `build/web` contém a versão pronta para deploy.
