# Meu App de Ícones

Atividade Prática 3.1 — Frameworks.

Aplicativo Flutter desenvolvido para praticar ícones, textos, botões,
`Container`, `Row`, `Column`, `ThemeData`, `StatelessWidget`,
`StatefulWidget`, `setState` e modularização.

## Estrutura

```
lib/
├── main.dart                  # MaterialApp e ThemeData
├── pages/
│   └── tela_home.dart         # Tela principal (StatefulWidget)
└── widgets/
    └── card_icone.dart        # Widget reutilizável CardIcone
```

## Como executar

```bash
flutter pub get
flutter run
```

## Recursos do app

A tela principal exibe quatro cards diferentes (Perfil, Configurações,
Favoritos e Notificações), cada um construído a partir do mesmo widget
`CardIcone`. Ao clicar no botão de um card, uma mensagem é atualizada na
parte superior da tela utilizando `setState`.
