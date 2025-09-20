import 'package:flutter/material.dart';

class GrammairePage extends StatelessWidget {
  final Map<String, List<Map<String, String>>> regles = {
    "Genres": [
      {
        "titre": "Masculin",
        "description":
            "Les mots masculins se terminent souvent par une consonne.",
      },
      {
        "titre": "Féminin",
        "description":
            "Les mots féminins se terminent souvent par 'ة' (ta marbouta).",
      },
    ],
    "Pronoms Personnels": [
      {"titre": "Je", "description": "أنا (ana)"},
      {"titre": "Tu (masc.)", "description": "أنتَ (anta)"},
      {"titre": "Tu (fém.)", "description": "أنتِ (anti)"},
      {"titre": "Il", "description": "هو (huwa)"},
      {"titre": "Elle", "description": "هي (hiya)"},
      {"titre": "Nous", "description": "نحن (naḥnu)"},
      {"titre": "Vous (masc.)", "description": "أنتم (antum)"},
      {"titre": "Vous (fém.)", "description": "أنتن (antunna)"},
      {"titre": "Ils", "description": "هم (hum)"},
      {"titre": "Elles", "description": "هن (hunna)"},
    ],
    "Conjugaison": [
      {
        "titre": "Présent",
        "description": "Ajout de préfixes comme 'ي' pour il/elle.",
      },
      {
        "titre": "Passé",
        "description": "Utilisation de suffixes selon le sujet.",
      },
    ],
    "Prépositions": [
      {"titre": "Dans", "description": "في (fī)"},
      {"titre": "Sur", "description": "على (‘alā)"},
      {"titre": "Avec", "description": "مع (ma‘a)"},
      {"titre": "Pour", "description": "لِـ (li-)"},
      {"titre": "De", "description": "من (min)"},
      {"titre": "Sans", "description": "بدون (bidūn)"},
      {"titre": "Entre", "description": "بين (bayna)"},
      {"titre": "Vers", "description": "إلى (ilā)"},
      {"titre": "Chez", "description": "عند (‘inda)"},
      {"titre": "Comme", "description": "مثل (mithl)"},
      {"titre": "Mais", "description": "لكن (lakin)"},
      {"titre": "Parce que", "description": "لأن (li'anna)"},
      {"titre": "Quand", "description": "متى (matā)"},
      {"titre": "Où", "description": "أين (ayna)"},
      {"titre": "Comment", "description": "كيف (kayfa)"},
      {"titre": "Pourquoi", "description": "لماذا (limādhā)"},
    ],
  };

  final Map<String, IconData> themeIcons = {
    "Genres": Icons.wc,
    "Pronoms": Icons.person,
    "Conjugaison": Icons.access_time,
    "Prépositions": Icons.accessibility,
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Grammaire"),
        backgroundColor: Colors.teal.shade700,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.teal.shade50, Colors.teal.shade200],
            begin: Alignment.topRight,
            end: Alignment.bottomRight,
          ),
        ),
        child: ListView(
          padding: const EdgeInsets.all(12),
          children: regles.entries.map((entry) {
            final String theme = entry.key;
            final List<Map<String, String>> items = entry.value;
            final IconData icon = themeIcons[theme] ?? Icons.book;

            return ExpansionTile(
              leading: CircleAvatar(
                backgroundColor: Colors.teal.shade400,
                child: Icon(icon, color: Colors.white),
              ),
              title: Text(
                theme,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.teal.shade900,
                ),
              ),
              children: items.map((item) {
                return Container(
                  margin: const EdgeInsets.symmetric(
                    vertical: 8,
                    horizontal: 18,
                  ),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.teal.shade100.withOpacity(0.6),
                        blurRadius: 10,
                        offset: Offset(3, 5),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item["titre"]!,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          color: Colors.teal.shade700,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        item["description"]!,
                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.black87,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            );
          }).toList(),
        ),
      ),
    );
  }
}
