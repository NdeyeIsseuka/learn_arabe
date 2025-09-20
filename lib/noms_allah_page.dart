import 'package:flutter/material.dart';

class NomsAllahPage extends StatelessWidget {
  final List<Map<String, String>> noms = [
    {
      "nom": "Allah",
      "signification": "Le nom divin, signifiant « Dieu » en arabe.",
    },
    {
      "nom": "Ar-Rahman",
      "signification":
          "Le Tout-Miséricordieux. Celui qui est rempli de miséricorde et de compassion envers toutes Ses créatures.",
    },
    {
      "nom": "Ar-Rahim",
      "signification":
          "Le Très-Miséricordieux. Celui qui est encore plus miséricordieux, spécifiquement envers les croyants.",
    },
    {
      "nom": "Al-Malik",
      "signification":
          "Le Souverain. Le Roi absolu et le Maître suprême de l'univers",
    },
    {
      "nom": "Al-Quddus",
      "signification":
          "Le Pur. Le Saint et le Pur, exempt de toute imperfection.",
    },
    {
      "nom": "As-Salam",
      "signification": "La Paix. La Source de toute paix et de sécurité.",
    },
    {
      "nom": "Al-Mu'min",
      "signification": "Le Garant. Celui qui accorde la sécurité et la foi.",
    },
    {
      "nom": "Al-Muhaymin",
      "signification":
          "Le Protecteur. Celui qui veille sur tout et protège toutes Ses créatures.",
    },
    {
      "nom": "Al-Aziz",
      "signification":
          "Le Tout-Puissant. Celui qui est invincible et au-dessus de toute chose.",
    },
    {
      "nom": "Al-Jabbar",
      "signification":
          "Le Contraignant. Celui qui impose Sa volonté et corrige les injustices.",
    },
    {
      "nom": "Al-Mutakabbir",
      "signification":
          "Le Suprême. Celui qui est au-dessus de toute chose et digne de toute grandeur.",
    },
    {
      "nom": "Al-Khaliq",
      "signification": "Le Créateur. Celui qui crée tout à partir de rien.",
    },
    {
      "nom": "Al-Bari'",
      "signification":
          "Le Producteur. Celui qui façonne et donne forme à Ses créations.",
    },
    {
      "nom": "Al-Musawwir",
      "signification":
          "Le Formateur. Celui qui donne forme et apparence à Ses créations.",
    },
    {
      "nom": "Al-Ghaffar",
      "signification":
          "Le Grand Pardonneur. Celui qui pardonne abondamment les péchés.",
    },
    {
      "nom": "Al-Qahhar",
      "signification":
          "Le Tout-Dominant. Celui qui domine toute chose par Sa puissance.",
    },
    {
      "nom": "Al-Wahhab",
      "signification":
          "Le Donateur. Celui qui donne généreusement sans attendre de retour.",
    },
    {
      "nom": "Ar-Razzaq",
      "signification":
          "Le Pourvoyeur. Celui qui pourvoit à tous les besoins de Ses créatures.",
    },
    {
      "nom": "Al-Fattah",
      "signification":
          "L'Ouvert. Celui qui ouvre les portes de la réussite et de la guidance.",
    },
    {
      "nom": "Al-Alim",
      "signification":
          "L'Omniscient. Celui qui sait tout, visible et invisible.",
    },
    {
      "nom": "Al-Qabid",
      "signification":
          "Le Retenteur. Celui qui retient et contrôle toute chose.",
    },
    {
      "nom": "Al-Basit",
      "signification": "L'Étendant. Celui qui étend et accorde la prospérité.",
    },
    {
      "nom": "Al-Khafid",
      "signification":
          "L'Abaisseur. Celui qui abaisse les orgueilleux et élève les humbles.",
    },
    {
      "nom": "Ar-Rafi'",
      "signification": "L'Éleveur. Celui qui élève en rang et honore.",
    },
    {
      "nom": "Al-Mu'izz",
      "signification":
          "Le Donneur de Honneur. Celui qui honore et accorde la puissance.",
    },
    {
      "nom": "Al-Mudhill",
      "signification":
          "L'Avilisseur. Celui qui humilie ceux qui s'opposent à Lui.",
    },
    {
      "nom": "As-Sami'",
      "signification":
          "L'Audient. Celui qui entend tout, les voix visibles et invisibles.",
    },
    {
      "nom": "Al-Basir",
      "signification":
          "Le Clairvoyant. Celui qui voit tout, les actions visibles et invisibles.",
    },
    {
      "nom": "Al-Hakam",
      "signification":
          "Le Juge. Celui qui juge avec justice entre Ses créatures.",
    },
    {
      "nom": "Al-Adl",
      "signification":
          "L'Équitable. Celui qui est parfaitement juste dans Ses jugements.",
    },
    {
      "nom": "Al-Latif",
      "signification":
          "Le Subtil. Celui qui est doux, bienveillant et subtil dans Ses actions.",
    },
    {
      "nom": "Al-Khabir",
      "signification": "L'Informé. Celui qui est pleinement conscient de tout.",
    },
    {
      "nom": "Al-Halim",
      "signification":
          "Le Clément. Celui qui est patient et indulgent envers Ses créatures.",
    },
    {
      "nom": "Al-Azim",
      "signification":
          "L'Immense. Celui qui est immense en grandeur et en pouvoir.",
    },
    {
      "nom": "Al-Ghafur",
      "signification":
          "Le Tout-Pardonnant. Celui qui pardonne abondamment les péchés.",
    },
    {
      "nom": "Ash-Shakur",
      "signification":
          "Le Reconnaissant. Celui qui récompense abondamment les bonnes actions.",
    },
    {
      "nom": "Al-Aliyy",
      "signification":
          "Le Très-Haut. Celui qui est au-dessus de toute chose en grandeur.",
    },
    {
      "nom": "Al-Kabir",
      "signification":
          "Le Grand. Celui qui est grand en puissance et en majesté.",
    },
    {
      "nom": "Al-Hafiz",
      "signification":
          "Le Gardien. Celui qui protège et préserve toutes Ses créatures.",
    },
    {
      "nom": "Al-Muqit",
      "signification":
          "Le Nourricier. Celui qui pourvoit à la subsistance de toutes Ses créatures.",
    },
    {
      "nom": "Al-Hasib",
      "signification":
          "Le Comptable. Celui qui tient compte de toutes les actions.",
    },
    {
      "nom": "Al-Jalil",
      "signification":
          "Le Majestueux. Celui qui est digne de toute grandeur et majesté.",
    },
    {
      "nom": "Al-Karim",
      "signification":
          "Le Généreux. Celui qui est généreux et noble dans Ses dons.",
    },
    {
      "nom": "Ar-Raqib",
      "signification":
          "L'Observateur. Celui qui observe tout, rien ne Lui échappe.",
    },
    {
      "nom": "Al-Mujib",
      "signification":
          "L'Exauceur. Celui qui répond aux prières et aux besoins de Ses créatures.",
    },
    {
      "nom": "Al-Wasi'",
      "signification":
          "L'Omniprésent. Celui dont la miséricorde et la connaissance englobent toute chose.",
    },
    {
      "nom": "Al-Hakim",
      "signification":
          "Le Sage. Celui qui est parfaitement sage dans Ses décisions.",
    },
    {
      "nom": "Al-Wadud",
      "signification":
          "Le Très-Aimant. Celui qui est plein d'amour et de bienveillance envers Ses créatures.",
    },
    {
      "nom": "Al-Majid",
      "signification":
          "Le Glorieux. Celui qui est digne de toute gloire et honneur.",
    },
    {
      "nom": "Al-Ba'ith",
      "signification":
          "Le Ressusciteur. Celui qui ressuscitera les morts le Jour du Jugement.",
    },
    {
      "nom": "Ash-Shahid",
      "signification":
          "Le Témoin. Celui qui est témoin de tout ce qui se passe.",
    },
    {
      "nom": "Al-Haqq",
      "signification": "La Vérité. Celui qui est la vérité absolue.",
    },
    {
      "nom": "Al-Wakil",
      "signification":
          "Le Représentant. Celui en qui on peut placer sa confiance.",
    },
    {
      "nom": "Al-Qawiyy",
      "signification": "Le Fort. Celui qui est tout-puissant et invincible.",
    },
    {
      "nom": "Al-Matin",
      "signification": "Le Robuste. Celui qui est ferme et inébranlable.",
    },
    {
      "nom": "Al-Waliyy",
      "signification":
          "L'Ami. Celui qui est l'ami et le protecteur des croyants.",
    },
    {
      "nom": "Al-Hamid",
      "signification": "Le Loué. Celui qui est digne de toute louange.",
    },
    {
      "nom": "Al-Muhsi",
      "signification":
          "Le Comptable. Celui qui compte toutes les choses avec précision.",
    },
    {
      "nom": "Al-Mubdi'",
      "signification": "L'Initiateur. Celui qui crée et initie toute chose.",
    },
    {
      "nom": "Al-Mu'id",
      "signification":
          "Le Rénovateur. Celui qui ramène à la vie et renouvelle toute chose.",
    },
    {
      "nom": "Al-Muhyi",
      "signification": "Le Vivificateur. Celui qui donne la vie.",
    },
    {
      "nom": "Al-Mumit",
      "signification": "Le Donneur de Mort. Celui qui prend la vie.",
    },
    {
      "nom": "Al-Hayy",
      "signification": "Le Vivant. Celui qui est éternellement vivant.",
    },
    {
      "nom": "Al-Qayyum",
      "signification":
          "L'Auto-Subsistant. Celui qui soutient et maintient toute chose.",
    },
    {
      "nom": "Al-Wajid",
      "signification": "L'Infaillible. Celui qui trouve toujours une solution.",
    },
    {
      "nom": "Al-Majid",
      "signification": "Le Noble. Celui qui est noble et digne de respect.",
    },
    {
      "nom": "Al-Wahid",
      "signification":
          "L'Unique. Celui qui est unique en Son essence et en Ses attributs.",
    },
    {
      "nom": "As-Samad",
      "signification":
          "L'Indépendant. Celui qui est indépendant de tout, tandis que tout dépend de Lui.",
    },
    {
      "nom": "Al-Qadir",
      "signification":
          "Le Tout-Puissant. Celui qui a le pouvoir absolu sur toute chose.",
    },
    {
      "nom": "Al-Muqtadir",
      "signification":
          "Le Maître Absolu. Celui qui contrôle toute chose par Sa volonté.",
    },
    {
      "nom": "Al-Muqaddim",
      "signification":
          "L'Avanceur. Celui qui avance et fait progresser selon Sa sagesse.",
    },
    {
      "nom": "Al-Mu'akhkhir",
      "signification": "Le Retardateur. Celui qui retarde selon Sa sagesse.",
    },
    {
      "nom": "Al-Awwal",
      "signification": "Le Premier. Celui qui est le premier en existence.",
    },
    {
      "nom": "Al-Akhir",
      "signification": "Le Dernier. Celui qui est le dernier en existence.",
    },
    {
      "nom": "Az-Zahir",
      "signification":
          "L'Évident. Celui dont la présence est évidente partout.",
    },
    {
      "nom": "Al-Batin",
      "signification":
          "Le Caché. Celui dont la présence est cachée mais omniprésente.",
    },
    {
      "nom": "Al-Waliyy",
      "signification":
          "Le Protecteur. Celui qui protège et soutient Ses créatures.",
    },
    {
      "nom": "Al-Muta'ali",
      "signification":
          "Le Très-Haut. Celui qui est au-dessus de toute chose en grandeur et en majesté.",
    },
    {
      "nom": "Al-Barr",
      "signification":
          "Le Bienfaiteur. Celui qui est source de toute bonté et bienveillance.",
    },
    {
      "nom": "At-Tawwab",
      "signification":
          "L'Accueillant au Repentir. Celui qui accepte le repentir de Ses créatures.",
    },
    {
      "nom": "Al-Muntaqim",
      "signification": "Le Vengeur. Celui qui punit les injustes.",
    },
    {
      "nom": "Al-'Afuww",
      "signification": "Le Pardonneur. Celui qui pardonne les offenses.",
    },
    {
      "nom": "Ar-Ra'uf",
      "signification": "Le Très-Clément. Celui qui est plein de compassion.",
    },
    {
      "nom": "Malik-ul-Mulk",
      "signification":
          "Le Souverain du Royaume. Celui qui règne sur tout l'univers.",
    },
    {
      "nom": "Dhul-Jalali wal-Ikram",
      "signification":
          "Le Possesseur de la Majesté et de la Générosité. Celui qui est majestueux et généreux.",
    },
    {
      "nom": "Al-Muqsit",
      "signification":
          "L'Équitable. Celui qui traite tout le monde avec justice.",
    },
    {
      "nom": "Al-Jami'",
      "signification":
          "L'Assembleur. Celui qui rassemble toutes Ses créatures.",
    },
    {
      "nom": "Al-Ghaniyy",
      "signification":
          "Le Riche. Celui qui est indépendant de tout, tandis que tout dépend de Lui.",
    },
    {
      "nom": "Al-Mughni",
      "signification": "L'Enrichisseur. Celui qui enrichit Ses créatures.",
    },
    {
      "nom": "Al-Mani'",
      "signification":
          "Le Défenseur. Celui qui protège et défend Ses créatures.",
    },
    {
      "nom": "Ad-Darr",
      "signification":
          "Le Nuisible. Celui qui peut causer le mal selon Sa volonté.",
    },
    {
      "nom": "An-Nafi'",
      "signification":
          "Le Bienfaiteur. Celui qui peut accorder le bien selon Sa volonté.",
    },
    {
      "nom": "An-Nur",
      "signification":
          "La Lumière. Celui qui illumine les cœurs et les esprits.",
    },
    {
      "nom": "Al-Hadi",
      "signification": "Le Guide. Celui qui guide vers le droit chemin.",
    },
    {
      "nom": "Al-Badi'",
      "signification": "L'Incomparable. Celui qui crée sans modèle ni exemple.",
    },
    {
      "nom": "Al-Baqi",
      "signification": "L'Éternel. Celui qui demeure éternellement.",
    },
    {
      "nom": "Al-Warith",
      "signification": "L'Héritier. Celui qui hérite de toute chose.",
    },
    {
      "nom": "Ar-Rashid",
      "signification": "Le Guide Parfait. Celui qui guide parfaitement.",
    },
    {
      "nom": "As-Sabur",
      "signification": "Le Patient. Celui qui est infiniment patient.",
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Les noms d'Allah")),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFFFD700), Color(0xFF1E3C72)], // or + bleu nuit
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: ListView(
          children: noms.map((item) {
            return Card(
              color: Colors.white.withOpacity(0.85),
              margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              elevation: 4,
              child: ListTile(
                title: Text(
                  item["nom"]!,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.teal,
                  ),
                ),
                subtitle: Text(
                  item["signification"]!,
                  style: const TextStyle(fontSize: 16, color: Colors.black87),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
