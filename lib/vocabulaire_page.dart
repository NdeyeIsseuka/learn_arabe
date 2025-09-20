import 'package:flutter/material.dart';

class VocabulairePage extends StatelessWidget {
  final Map<String, List<Map<String, String>>> themes = {
    "Objets": [
      {"ar": "كتاب", "fr": "Livre"},
      {"ar": "قلم", "fr": "Stylo"},
      {"ar": "كرسي", "fr": "Chaise"},
      {"ar": "طاولة", "fr": "Table"},
      {"ar": "باب", "fr": "Porte"},
      {"ar": "نافذة", "fr": "Fenêtre"},
      {"ar": "هاتف", "fr": "Téléphone"},
      {"ar": "كمبيوتر", "fr": "Ordinateur"},
      {"ar": "ساعة", "fr": "Montre"},
      {"ar": "مفتاح", "fr": "Clé"},
    ],
    "Maison & Lieux": [
      {"ar": "بيت", "fr": "Maison"},
      {"ar": "مدرسة", "fr": "École"},
      {"ar": "مسجد", "fr": "Mosquée"},
      {"ar": "مستشفى", "fr": "Hôpital"},
      {"ar": "سوق", "fr": "Marché"},
      {"ar": "شارع", "fr": "Rue"},
      {"ar": "مدينة", "fr": "Ville"},
      {"ar": "قرية", "fr": "Village"},
    ],
    "Nature": [
      {"ar": "شمس", "fr": "Soleil"},
      {"ar": "قمر", "fr": "Lune"},
      {"ar": "ماء", "fr": "Eau"},
      {"ar": "نار", "fr": "Feu"},
      {"ar": "شجرة", "fr": "Arbre"},
      {"ar": "زهرة", "fr": "Fleur"},
      {"ar": "جبل", "fr": "Montagne"},
      {"ar": "نهر", "fr": "Rivière"},
      {"ar": "بحر", "fr": "Mer"},
      {"ar": "سماء", "fr": "Ciel"},
    ],
    "Famille": [
      {"ar": "أب", "fr": "Père"},
      {"ar": "أم", "fr": "Mère"},
      {"ar": "أخ", "fr": "Frère"},
      {"ar": "أخت", "fr": "Sœur"},
      {"ar": "جد", "fr": "Grand-père"},
      {"ar": "جدة", "fr": "Grand-mère"},
      {"ar": "ابن", "fr": "Fils"},
      {"ar": "ابنة", "fr": "Fille"},
      {"ar": "زوج", "fr": "Mari"},
      {"ar": "زوجة", "fr": "Femme"},
    ],
    "Nourriture & Boissons": [
      {"ar": "ماء", "fr": "Eau"},
      {"ar": "خبز", "fr": "Pain"},
      {"ar": "تفاح", "fr": "Pomme"},
      {"ar": "لحم", "fr": "Viande"},
      {"ar": "سمك", "fr": "Poisson"},
      {"ar": "شاي", "fr": "Thé"},
      {"ar": "قهوة", "fr": "Café"},
      {"ar": "حليب", "fr": "Lait"},
      {"ar": "عصير", "fr": "Jus"},
      {"ar": "سكر", "fr": "Sucre"},
    ],
    "Animaux": [
      {"ar": "قط", "fr": "Chat"},
      {"ar": "كلب", "fr": "Chien"},
      {"ar": "حصان", "fr": "Cheval"},
      {"ar": "بقرة", "fr": "Vache"},
      {"ar": "غنم", "fr": "Mouton"},
      {"ar": "دجاجة", "fr": "Poulet"},
      {"ar": "سمكة", "fr": "Poisson"},
      {"ar": "فأر", "fr": "Souris"},
      {"ar": "أرنب", "fr": "Lapin"},
      {"ar": "نمر", "fr": "Tigre"},
    ],
    "Couleurs": [
      {"ar": "أحمر", "fr": "Rouge"},
      {"ar": "أزرق", "fr": "Bleu"},
      {"ar": "أخضر", "fr": "Vert"},
      {"ar": "أصفر", "fr": "Jaune"},
      {"ar": "أسود", "fr": "Noir"},
      {"ar": "أبيض", "fr": "Blanc"},
      {"ar": "برتقالي", "fr": "Orange"},
      {"ar": "وردي", "fr": "Rose"},
      {"ar": "بنفسجي", "fr": "Violet"},
      {"ar": "بني", "fr": "Marron"},
    ],
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Vocabulaire"),
        backgroundColor: Colors.teal.shade700,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.teal.shade50, Colors.teal.shade200],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: ListView(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
          children: themes.entries.map((entry) {
            final theme = entry.key;
            final mots = entry.value;
            return Container(
              margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.teal.shade100, Colors.teal.shade300],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.teal.shade200.withOpacity(0.5),
                    blurRadius: 8,
                    offset: const Offset(3, 3),
                  ),
                ],
              ),
              child: ExpansionTile(
                title: Text(
                  theme,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    shadows: [
                      Shadow(
                        blurRadius: 2,
                        color: Colors.black45,
                        offset: Offset(1, 1),
                      ),
                    ],
                  ),
                ),
                children: mots.map((item) {
                  return Card(
                    margin: const EdgeInsets.symmetric(
                      vertical: 4,
                      horizontal: 12,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 4,
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: Colors.teal.shade700,
                        child: Text(
                          item["ar"]![0],
                          style: const TextStyle(
                            fontSize: 22,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      title: Text(
                        item["ar"]!,
                        textAlign: TextAlign.right,
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.teal,
                        ),
                      ),
                      subtitle: Text(
                        item["fr"]!,
                        style: const TextStyle(
                          fontSize: 18,
                          color: Colors.black87,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
