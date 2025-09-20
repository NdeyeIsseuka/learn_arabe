import 'package:flutter/material.dart';

class ReligionPage extends StatelessWidget {
  final List<Map<String, String>> sections = [
    {
      "titre": "Qu'est-ce que l'Islam ?",
      "contenu":
          "L'islam est la religion révélée par Dieu (Allah) à l'humanité, à travers une longue lignée de prophètes, depuis Adam jusqu'à Mohammed (que la paix et les bénédictions de Dieu soient sur eux tous). Le mot « islam » provient de la racine arabe « sa-la-ma », qui signifie paix, soumission et sécurité. Ainsi, l'islam signifie littéralement « soumission à la volonté de Dieu », et c'est par cette soumission que l'on atteint la paix véritable, tant intérieure qu'extérieure."
          "L'islam n'est pas simplement une religion au sens restreint du terme, mais un mode de vie complet. Il régit tous les aspects de la vie humaine : spirituel, moral, social, économique et politique. Il enseigne que Dieu est unique, sans associé, et qu'Il est le seul digne d'adoration. L'islam rejette toute forme d'idolâtrie et appelle à un monothéisme pur."
          "Le message de l'islam est universel. Il ne s'adresse pas à un peuple ou à une nation en particulier, mais à toute l'humanité. Il transcende les frontières ethniques, culturelles et géographiques. Le Prophète Mohammed (paix et bénédictions de Dieu sur lui) a été envoyé comme miséricorde pour l'univers entier, et son message est le dernier et le plus complet, destiné à rester inchangé jusqu'au Jour du Jugement.",
    },
    {
      "titre": "Les sources principales",
      "contenu":
          "Le Coran et la Sunna sont les deux sources fondamentales de la religion musulmane."
          "Le Coran est le livre sacré de l'islam, révélé par Dieu au Prophète Mohammed (paix et bénédictions de Dieu sur lui) sur une période de 23 ans. Il est considéré comme la parole littérale de Dieu, inaltérée et éternelle. Le Coran aborde divers aspects de la vie, offrant des directives claires sur la foi, la morale, le culte, les relations sociales et les lois."
          "La Sunna, quant à elle, est l'ensemble des paroles, actions et approbations tacites du Prophète Mohammed (paix et bénédictions de Dieu sur lui). Elle sert de guide pratique pour interpréter et appliquer les enseignements du Coran. La Sunna est essentielle pour comprendre le contexte des révélations coraniques et pour mettre en œuvre les principes islamiques dans la vie quotidienne."
          "Ensemble, le Coran et la Sunna forment la base de la jurisprudence islamique (fiqh) et sont utilisés pour élaborer les lois et les pratiques religieuses. Ils sont étudiés et respectés par les musulmans du monde entier, qui cherchent à vivre conformément aux enseignements divins.",
    },
    {
      "titre": "Objectif de la religion",
      "contenu":
          "Adorer Allah seul, vivre selon Ses lois, et atteindre la paix intérieure et la réussite dans l'au-delà.",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Connaître sa religion"),
        backgroundColor: Colors.teal.shade700,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.teal.shade100, Colors.teal.shade300],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: ListView(
          padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
          children: sections.map((item) {
            return Card(
              margin: EdgeInsets.symmetric(vertical: 8),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              color: Colors.white.withOpacity(0.9),
              elevation: 6,
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item["titre"]!,
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.teal.shade900,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      item["contenu"]!,
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey.shade800,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
