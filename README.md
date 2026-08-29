# Explore Mundo

Aplicativo feito em Flutter para a disciplina **DGT2812 - Desenvolvimento de Aplicativos Móveis com Flutter**.

O projeto simula uma agência de viagens com foco em uma interface simples, responsiva e fácil de navegar.

![Banner da Patagônia](assets/images/explore_mundo_patagonia_banner.png)

## O que tem no app

- banner com destinos clicáveis;
- busca rápida por destino;
- navegação entre Destinos, Pacotes, Contato e Sobre;
- página de detalhes com informações, avaliação e comentários;
- ações de ligar, rota e compartilhar;
- lista de pacotes e formulário de reserva;
- formulário de contato com validação;
- layout adaptado para celular, web e desktop.

## Estrutura usada

| Recurso | Uso |
| --- | --- |
| `MaterialApp`, `Scaffold` e `AppBar` | base das telas |
| `Image.asset` | imagens locais dos destinos |
| `Row` e `Column` | organização dos blocos |
| `ListView` | conteúdo rolável |
| `Stack` | banner com sobreposição |
| Navegação | acesso às telas do app |
| Formulários | reserva e contato |

> O antigo `RaisedButton` foi substituído por `ElevatedButton`.

## Como rodar

```powershell
flutter pub get
flutter run
```

Se quiser escolher uma plataforma:

```powershell
flutter run -d chrome
flutter run -d windows
```

## Testes

```powershell
flutter analyze
flutter test
flutter build web
flutter build apk --debug
```

## Organização

```text
assets/images/         imagens do projeto
lib/                   código principal
test/                  testes automatizados
documentacao_projeto_explore_mundo.pdf  documentação final em PDF
```
