import 'package:flutter/material.dart';

class LeconsPage extends StatelessWidget {
  final Map<String, String> lecons = {
    "Fatha":
        "Une petite barre oblique au-dessus de la lettre. Elle indique le son 'a'. Exemple : (ba) بَ",
    "Kasra":
        "Une petite barre oblique en dessous de la lettre. Elle indique le son 'i'. Exemple : (bi) بِ",
    "Damma":
        "Un petit cercle au-dessus de la lettre. Elle indique le son 'u'. Exemple : (bou) بُ",
    "Soukoun":
        "Un petit cercle au-dessus de la lettre. Il indique l'absence de voyelle. Exemple : (be) بْ",
    "Tanwin Fatha":
        "Double fatha indiquant une voyelle nasalisée 'an'. Exemple : (ban) بً",
    "Tanwin Kasra":
        "Double kasra indiquant une voyelle nasalisée 'in'. Exemple : (bin) بٍِ",
    "Tanwin Damma":
        "Double damma indiquant une voyelle nasalisée 'un'. Exemple : (boun) بٌ",
    "Chadda":
        "Un petit 'w' au-dessus de la lettre. Il indique la double prononciation de la lettre. Exemple : (bb) بّ",
    "Alif":
        "La première lettre de l'alphabet arabe. Elle est souvent utilisée pour prolonger le son 'a'. Exemple : (aa) آ",
    "Ya":
        "La lettre 'Ya' représente le son 'i' ou 'y'. Exemple : (yi) يِ ou (ya) يَ",
    "Waw":
        "La lettre 'Waw' représente le son 'u' ou 'w'. Exemple : (wu) وُ ou (wa) وَ",
    "Hamza":
        "La lettre 'Hamza' représente un coup de glotte. Elle peut apparaître au début, au milieu ou à la fin d'un mot. Exemple : (ʾa) أَ, (ʾi) إِ, (ʾu) أُ",
    "Madda":
        "Un signe au-dessus de l'Alif indiquant une prolongation du son 'a'. Exemple : (ā) آ",
    "Tashkeel combinés":
        "Combinaisons de signes diacritiques pour indiquer des sons spécifiques. Exemple : (bā) بَا, (bī) بِى, (bū) بُو",
    "Liaison (Wasl)":
        "Un signe indiquant la liaison entre deux mots. Exemple : (wa) وَ",
    "Shadda avec Tanwin":
        "Indique la double prononciation avec une voyelle nasalisée. Exemple : (bbān) بًّ, (bbīn) بٍِّ, (bbūn) بٌّ",
    "Alif Maqsura":
        "Une variante de l'Alif qui ressemble à un Ya sans points. Elle est utilisée à la fin des mots. Exemple : (ā) ى",
    "Hamza sur Alif":
        "Indique un coup de glotte sur l'Alif. Exemple : (ʾā) أَ, (ʾī) إِ, (ʾū) أُ",
    "Hamza sur Ya et Waw":
        "Indique un coup de glotte sur Ya et Waw. Exemple : (ʾī) ئِ, (ʾū) ؤُ",
    "Tashkeel dans les mots courants":
        "Utilisation des signes diacritiques dans des mots courants pour faciliter la lecture. Exemple : (kitāb) كِتَاب, (madrasah) مَدْرَسَة",
    "Tashkeel dans les phrases":
        "Utilisation des signes diacritiques dans des phrases pour clarifier la prononciation. Exemple : (al-kitābu jayyidun) الْكِتَابُ جَيِّدٌ",
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Leçons")),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.teal, Colors.blueAccent],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: ListView(
          children: lecons.entries.map((entry) {
            return Card(
              color: Colors.white.withOpacity(0.85), // semi-transparent
              margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              elevation: 5,
              child: ListTile(
                leading: const Icon(Icons.menu_book, color: Colors.teal),
                title: Text(
                  entry.key,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                subtitle: Text(
                  entry.value,
                  style: const TextStyle(fontSize: 18, color: Colors.black87),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
