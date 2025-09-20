import 'package:flutter/material.dart';
import 'package:projet_learn_arabe/exercices_page.dart';
import 'package:projet_learn_arabe/lessons_page.dart';
import 'alphabet_page.dart';
import 'vocabulaire_page.dart';
import 'grammaire_page.dart';
import 'expressionscourantes_pages.dart';
import 'tawhid_page.dart';
import 'religion_page.dart';
import 'prophetes_page.dart';
import 'piliers_page.dart';
import 'noms_allah_page.dart';
import 'package:flutter/material.dart';

class ModulesPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Modules de cours')),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.teal, Colors.blueAccent],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: ListView(
          children: [
            _buildModuleTile(context, Icons.star, "Tawhid", TawhidPage()),
            _buildModuleTile(
              context,
              Icons.book,
              "Connaître sa religion",
              ReligionPage(),
            ),
            _buildModuleTile(
              context,
              Icons.history,
              "Histoire des prophètes",
              ProphetesPage(),
            ),
            _buildModuleTile(
              context,
              Icons.account_balance,
              "Les piliers de l'Islam",
              PiliersPage(),
            ),
            _buildModuleTile(
              context,
              Icons.lightbulb,
              "Les noms d'Allah",
              NomsAllahPage(),
            ),
            _buildModuleTile(
              context,
              Icons.text_fields,
              "Alphabet",
              AlphabetPage(),
            ),
            _buildModuleTile(
              context,
              Icons.translate,
              "Vocabulaire",
              VocabulairePage(),
            ),
            _buildModuleTile(context, Icons.rule, "Grammaire", GrammairePage()),
            _buildModuleTile(context, Icons.menu_book, "Modules", LeconsPage()),
            _buildModuleTile(
              context,
              Icons.chat,
              "Expressions courantes",
              ExpressionsPage(),
            ),
            _buildModuleTile(context, Icons.edit, "Exercices", ExercicesPage()),
          ],
        ),
      ),
    );
  }

  Widget _buildModuleTile(
    BuildContext context,
    IconData icon,
    String title,
    Widget page,
  ) {
    return Card(
      color: Colors.white.withOpacity(0.8),
      margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
      child: ListTile(
        leading: Icon(icon, color: Colors.teal),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => page),
          );
        },
      ),
    );
  }
}
