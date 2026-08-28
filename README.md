# Explore Mundo

Aplicativo multiplataforma desenvolvido para o Trabalho Prático da disciplina
**DGT2812 - Desenvolvimento de Aplicativos Móveis com Flutter**.

O projeto adapta o roteiro de layout do enunciado para a agência de viagens
fictícia Explore Mundo. A mesma base responsiva atende Android, iOS, Web e
Windows.

![Banner da Patagônia](assets/images/explore_mundo_patagonia_banner.png)

## Funcionalidades

- banner interativo com três destinos e navegação por páginas;
- busca rápida por destino ou localização;
- navegação responsiva para Destinos, Pacotes, Contato e Sobre nós;
- página detalhada com localização, avaliação, destaques e comentários;
- ações de ligar, consultar rota e compartilhar;
- catálogo de pacotes e formulário validado de reserva;
- formulário de contato com validação e confirmação;
- interface rolável e adaptável a celulares, tablets e desktops.

## Correspondência com o enunciado

| Requisito | Implementação |
| --- | --- |
| `MaterialApp`, `Scaffold` e `AppBar` | Estrutura raiz e telas do aplicativo |
| Imagem local com `Image.asset` | Três imagens em `assets/images/`, usando `BoxFit.cover` |
| Seção de título | `Container`, `Row`, `Expanded`, `Column`, textos, estrela e avaliação |
| Seção de botões | Método `_buildButtonColumn`, três colunas e `MainAxisAlignment.spaceEvenly` |
| Seção de texto | `Container` com preenchimento e `Text(softWrap: true)` |
| Conteúdo rolável | Corpo principal e telas de conteúdo em `ListView` |
| Banner interativo | Toque abre a página do destino selecionado |
| Barra de navegação | Links na `AppBar` em telas largas e `Drawer` em telas estreitas |
| Pesquisa rápida | Filtro instantâneo por nome e localização |
| Reservas, avaliações e contato | Fluxos próprios com formulários e feedback visual |

> O antigo `RaisedButton`, citado nos objetivos do material, foi substituído
> pelo seu equivalente atual no Material Design, `ElevatedButton`.

## Como executar

Pré-requisitos: Flutter SDK configurado e um dispositivo, emulador ou navegador
compatível.

```powershell
flutter pub get
flutter run
```

Para escolher uma plataforma explicitamente:

```powershell
flutter run -d chrome
flutter run -d windows
```

## Qualidade e testes

```powershell
dart format --output=none --set-exit-if-changed .
flutter analyze
flutter test
flutter build web
flutter build apk --debug
```

Os testes de widget cobrem carregamento inicial, pesquisa, navegação para os
detalhes e validação dos formulários principais.

## Estrutura principal

```text
assets/images/         imagens locais dos destinos
lib/data/              catálogo em memória
lib/models/            modelo de destino
lib/screens/           telas e fluxos de navegação
lib/widgets/           componentes reutilizáveis
test/                  testes automatizados
docs/                  documentação final em PDF
```

## Entrega

A documentação detalhada está em
[`docs/documentacao_projeto_explore_mundo.pdf`](docs/documentacao_projeto_explore_mundo.pdf).
O repositório deve ser publicado em um serviço Git e o link compartilhado na
Sala de Aula Virtual, conforme indicado no enunciado.
