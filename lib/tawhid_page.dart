import 'package:flutter/material.dart';

class TawhidPage extends StatelessWidget {
  final List<Map<String, String>> sections = [
    {
      "titre": "Définition",
      "contenu":
          "Le Tawhid est l'unicité d'Allah dans Sa seigneurie, Ses noms et attributs, et Son adoration.",
    },
    {
      "titre": "Types de Tawhid",
      "contenu":
          "1. Tawhid ar-Rububiyyah: Reconnaître qu'Allah est le seul Créateur et Souverain de l'univers.\n"
          "2. Tawhid al-Uluhiyyah: Adorer Allah seul sans associer de partenaires.\n"
          "3. Tawhid al-Asma wa Sifat: Attribuer à Allah Ses noms et attributs tels qu'ils sont mentionnés dans le Coran et la Sunnah.",
    },
    {
      "titre": "Importance",
      "contenu":
          "C'est le fondement de la foi islamique. Sans Tawhid, les actes ne sont pas acceptés.",
    },
    {
      "titre": "Le Chirk, qu'Allah nous en préserve",
      "contenu":
          "Le péché impardonnable et redouté si l'on s'éloigne de l'Unicité d'Allah s'appelle l'associationnisme (Chirk)."
          "Il consiste à associer d'autres divinités ou partenaires à Allah dans Son adoration, Ses noms ou Ses attributs."
          "Le Chirk est considéré comme le plus grand péché en Islam et est strictement interdit."
          "Il est essentiel de comprendre et d'éviter le Chirk pour maintenir la pureté de la foi islamique."
          "Le Chirk peut se manifester de différentes manières, telles que l'adoration d'idoles, la croyance en des forces surnaturelles autres qu'Allah, ou même l'attribution de qualités divines à des êtres humains ou des objets.",
    },
    {
      "titre": "Conclusion",
      "contenu":
          "Le Tawhid est essentiel pour tout musulman et doit être compris et pratiqué correctement.",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Tawhid"),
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
          children: sections.asMap().entries.map((entry) {
            int index = entry.key;
            Map<String, String> item = entry.value;
            return Card(
              margin: const EdgeInsets.symmetric(vertical: 8),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              color: Colors.white.withOpacity(0.9),
              elevation: 6,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        // Cercle avec numéro
                        Container(
                          width: 30,
                          height: 30,
                          decoration: BoxDecoration(
                            color: Colors.teal.shade700,
                            shape: BoxShape.circle,
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            '${index + 1}', // numéro à afficher
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            item["titre"]!,
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Colors.teal.shade900,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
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
