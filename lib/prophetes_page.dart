import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class ProphetesPage extends StatelessWidget {
  final List<Map<String, String>> sections = [
    {
      "titre": "Adam عليه السلام",
      "contenu":
          "Premier homme et premier prophète. Créé par Allah, il a vécu au paradis avant d'être envoyé sur Terre.",
      "lien": "https://myislam.org/fr/prophete-adam/",
    },
    {
      "titre": "Noé (Nuh) عليه السلام",
      "contenu":
          "Appelé à prêcher l’unicité d’Allah. Connu pour l’arche et le déluge.",
      "lien": "https://myislam.org/fr/prophete-nouh/",
    },
    {
      "titre": "Ibrahim عليه السلام",
      "contenu":
          "Le père des prophètes. Modèle de foi et de soumission à Allah.",
      "lien": "https://humanappeal.fr/news/2018/l-histoire-du-prophete-ibrahim",
    },
    {
      "titre": "Moussa عليه السلام",
      "contenu":
          "Envoyé au peuple de Pharaon. Il a reçu la Torah et libéré les enfants d’Israël.",
      "lien":
          "https://www.islam.ms/histoire-recit-prophete-moussa-moise#gsc.tab=0",
    },
    {
      "titre": "Issa (Jésus) عليه السلام",
      "contenu":
          "Prophète né miraculeusement. Il a prêché la foi et accompli des miracles.",
      "lien":
          "https://al-dirassa.com/fr/qui-est-le-prophete-issa-jesus-en-islam/?srsltid=AfmBOoo099ltsybCsUTs41ussLX8datFymyFP2OfbXMWxlqw-EvnLek2",
    },
    {
      "titre": "Yusuf (Joseph) عليه السلام",
      "contenu":
          "Connu pour sa beauté et sa sagesse. Il a interprété les rêves et est devenu un conseiller puissant en Égypte.",
      "lien": "https://www.islam.ms/prophete-youssouf-josephe#gsc.tab=0",
    },
    {
      "titre": "Dawud (David) عليه السلام",
      "contenu":
          "Roi et prophète. Il a reçu les Psaumes (Zabur) et est connu pour sa justice.",
      "lien":
          "https://www.islam.ms/miracles-prophete-roi-dawoud-david#gsc.tab=0",
    },
    {
      "titre": "Suleiman (Salomon) عليه السلام",
      "contenu":
          "Fils de David, connu pour sa sagesse et son royaume étendu. Il pouvait communiquer avec les animaux.",
      "lien":
          "https://www.islamweb.net/fr/article/195019/L%E2%80%99histoire-du-proph%C3%A8te-Sulaym%C3%A2n-I",
    },
    {
      "titre": "Yunus (Jonas) عليه السلام",
      "contenu":
          "Envoyé à Ninive. Connu pour avoir été avalé par un grand poisson avant de se repentir.",
      "lien": "https://www.islam.ms/prophete-younous#gsc.tab=0",
    },
    {
      "titre": "Zakariya (Zacharie) عليه السلام",
      "contenu":
          "Prophète et père de Yahya (Jean). Il a prié pour un enfant malgré son âge avancé.",
      "lien":
          "https://www.islam.ms/histoire-prophetes-zakariyya-zakaria-zakaria-yahya-yahia-jean#gsc.tab=0",
    },
    {
      "titre": "Yahya (Jean le Baptiste) عليه السلام",
      "contenu":
          "Connu pour sa piété et son ascétisme. Il a prêché la repentance et préparé la voie pour Issa (Jésus).",
      "lien":
          "https://www.islam.ms/histoire-prophetes-zakariyya-zakaria-zakaria-yahya-yahia-jean#gsc.tab=0",
    },

    {
      "titre": "Muhammad ﷺ",
      "contenu":
          "Dernier prophète, envoyé à toute l’humanité avec le Coran comme guide.",
      "lien":
          "https://vous-avez-dit-arabe.webdoc.imarabe.org/religion/qu-est-ce-que-l-islam/qui-etait-muhammad",
    },
  ];

  Future<void> _launchURL(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    } else {
      throw "Impossible d'ouvrir $url";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Histoire des prophètes"),
        backgroundColor: Colors.teal.shade700,
      ),
      body: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.teal.shade50, Colors.teal.shade200],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: ListView.builder(
          itemCount: sections.length,
          itemBuilder: (context, index) {
            final item = sections[index];
            return Container(
              margin: const EdgeInsets.symmetric(vertical: 10),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.teal.shade100, Colors.teal.shade300],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.teal.shade200.withOpacity(0.6),
                    blurRadius: 12,
                    offset: const Offset(4, 6),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item["titre"]!,
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Colors.teal.shade900,
                      shadows: [
                        Shadow(
                          blurRadius: 2,
                          color: Colors.black26,
                          offset: Offset(1, 1),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    item["contenu"]!,
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.teal.shade800,
                      height: 1.4,
                      letterSpacing: 0.4,
                    ),
                  ),
                  if (item["lien"] != null && item["lien"]!.isNotEmpty) ...[
                    const SizedBox(height: 12),
                    GestureDetector(
                      onTap: () => _launchURL(item["lien"]!),
                      child: Text(
                        "En savoir plus",
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.green.shade900,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
