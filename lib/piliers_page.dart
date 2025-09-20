import 'package:flutter/material.dart';

class PiliersPage extends StatelessWidget {
  final List<Map<String, String>> piliers = [
    {
      "titre": "La profession de foi : la «Chahada» (الشهادة)",
      "contenu":
          "Il s'agit de l'essence même de la religion : l'affirmation de l'Unicité de Dieu. La profession de foi consiste à déclarer : «Ach-hadou al-la ilaha illa-llah, wa ach-hadou anna Mohammadan rasoulou-llah» (اشهد ان لآ اِلَـهَ اِلا الله وأشهد ان محمدا رسول الله) Cette déclaration signifie: « J'atteste qu'il n'y a pas d'autre dieu qu'Allah et que Mohammed est Son messager (prophète). »",
      "image": "assets/img/chahada.jpeg",
    },
    {
      "titre": "La prière : la «Salat» (الصلاة)",
      "contenu":
          "La prière est le deuxième pilier de l'Islam. Elle doit être accomplie cinq fois par jour : à l'aube (Fajr), à midi (Dhuhr), en milieu d'après-midi (Asr), au coucher du soleil (Maghrib) et le soir (Isha). La prière est un acte de dévotion qui renforce la relation entre le croyant et Dieu. La prière est courte, quelques minutes seulement, doit être précédée d'une ablution rituelle, et se pratique en se plaçant dans la direction  de la Kaaba, à La Mecque. Elle se fait individuellement ou en commun. Le vendredi, la prière du midi se fait de préférence en commun, à la mosquée. Le fait de prier ensemble renforce les bienfaits de la prière.",
      "image": "assets/img/salat.jpg",
    },
    {
      "titre": "L'aumône : la «Zakat» (الزكاة)",
      "contenu":
          "En arabe, ce mot signifie à la fois « purification » et « croissance ». La Zakat est une obligation pour les musulmans qui en ont les moyens financiers. Elle consiste à donner une partie de ses biens (généralement 2,5% de l'épargne annuelle) aux nécessiteux et aux pauvres. La Zakat purifie les biens du croyant et aide à réduire les inégalités sociales. D'ailleurs, pendant toute la durée du Ramadan le croyant se doit d'avoir une conduite exemplaire, et de consacrer le plus de temps possible à la prière et à la lecture du Coran",
      "image": "assets/img/zakat.jpeg",
    },
    {
      "titre": "Le jeûne  du mois de Ramadan (رَمَضَان) : le «Sawm» (الصوم)",
      "contenu":
          "Le jeûne du mois de Ramadan est un acte d'adoration obligatoire pour tous les musulmans adultes, sauf exceptions (maladie, voyage, menstruations, etc.). Pendant ce mois, les musulmans s'abstiennent de manger, de boire, de fumer et d'avoir des relations sexuelles de l'aube au coucher du soleil. Le jeûne vise à développer la piété, la patience et la solidarité avec les moins fortunés.",
      "image": "assets/img/ramadan.jpeg",
    },
    {
      "titre": " Le pèlerinage à la Mecque : Le Haj (الحج)",
      "contenu":
          "Le Hajj est un pèlerinage à La Mecque que tout musulman doit accomplir au moins une fois dans sa vie, s'il en a les moyens physiques et financiers. Le Hajj a lieu chaque année durant le mois lunaire de Dhou al-Hijja. Il comprend une série de rites symboliques qui commémorent les actes du prophète Abraham et de sa famille. Le pèlerinage, qui doit s'accomplir après une purification rituelle, comporte plusieurs rites successifs, dont les 7 circonvolutions autour de la Kaaba, au centre de la Grande Mosquée. La Kaaba est un sanctuaire cubique, construit par Ibrahim (Abraham) et son fils Ismaël, vers lequel se tournent les prières des Musulmans. Le point culminant du Haj est la station à Arafat, près de La Mecque, où tous les pèlerins sont rassemblés dans la prière, préfigurant, en quelque sorte, le Jour du Jugement. Le Haj s'achève par fête de l'Aïd El Kebir ou Aïd Al-Adha.",
      "image": "assets/img/hajj.jpeg",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Les piliers de l'Islam")),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.teal.shade100, Colors.teal.shade300],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: ListView(
          children: piliers.map((item) {
            return Card(
              color: Colors.white.withValues(),
              margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              elevation: 6,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(15),
                      child: Image.asset(
                        item["image"]!,
                        height: 150,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      item["titre"]!,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.teal,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      item["contenu"]!,
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.black87,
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
