import 'package:flutter/material.dart';
import '../widgets/card_icone.dart';

class TelaHome extends StatefulWidget {
  @override
  State<TelaHome> createState() => _TelaHomeState();
}

class _TelaHomeState extends State<TelaHome> {
  String mensagem = 'Clique em um dos botões para começar.';

  void alterarMensagem(String novaMensagem) {
    setState(() {
      mensagem = novaMensagem;
    });
  }

  @override
  Widget build(BuildContext context) {
    final cores = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Meu App de Ícones',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.white,
            letterSpacing: 2,
          ),
        ),
        backgroundColor: cores.primary,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: cores.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: cores.primary, width: 1),
              ),
              child: Text(
                mensagem,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: cores.primary,
                ),
              ),
            ),
            CardIcone(
              icone: Icons.person,
              titulo: 'Perfil',
              descricao: 'Veja e edite suas informações pessoais.',
              textoBotao: 'Acessar',
              cor: Colors.deepPurple,
              aoClicar: () => alterarMensagem('Você clicou em Perfil'),
            ),
            CardIcone(
              icone: Icons.settings,
              titulo: 'Configurações',
              descricao: 'Ajuste as preferências do aplicativo.',
              textoBotao: 'Abrir',
              cor: Colors.blueAccent,
              aoClicar: () => alterarMensagem('Você clicou em Configurações'),
            ),
            CardIcone(
              icone: Icons.favorite,
              titulo: 'Favoritos',
              descricao: 'Confira os itens que você marcou.',
              textoBotao: 'Ver lista',
              cor: Colors.pinkAccent,
              aoClicar: () => alterarMensagem('Você clicou em Favoritos'),
            ),
            CardIcone(
              icone: Icons.notifications,
              titulo: 'Notificações',
              descricao: 'Acompanhe os avisos mais recentes.',
              textoBotao: 'Conferir',
              cor: Colors.orangeAccent,
              aoClicar: () => alterarMensagem('Você clicou em Notificações'),
            ),
            const SizedBox(height: 24),
            const Padding(
              padding: EdgeInsets.only(bottom: 16),
              child: Text(
                'Aluno: João',
                style: TextStyle(
                  fontSize: 14,
                  fontStyle: FontStyle.italic,
                  color: Colors.black54,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
