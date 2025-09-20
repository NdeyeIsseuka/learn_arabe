import 'package:flutter/material.dart';

class ExpressionsPage extends StatelessWidget {
  final List<Map<String, String>> expressions = [
    {"ar": "كيف حالك؟", "fr": "Comment ça va ?", "phonetic": "Kayfa haluka?"},
    {
      "ar": "أنا بخير، الحمد لله",
      "fr": "Je vais bien, grâce à Dieu",
      "phonetic": "Ana bikhayr, alhamdulillah",
    },
    {"ar": "أنا بخير", "fr": "Je vais bien", "phonetic": "Ana bikhayr"},
    {
      "ar": "ما اسمك؟",
      "fr": "Comment tu t'appelles ?",
      "phonetic": "Ma ismuka?",
    },
    {"ar": "إلى اللقاء", "fr": "Au revoir", "phonetic": "Ila al-liqaa"},
    {"ar": "من فضلك", "fr": "S'il te plaît", "phonetic": "Min fadlik"},
    {"ar": "عفواً", "fr": "De rien / Excuse-moi", "phonetic": "Afwan"},
    {"ar": "شكراً", "fr": "Merci", "phonetic": "Shukran"},
    {"ar": "نعم", "fr": "Oui", "phonetic": "Na'am"},
    {"ar": "لا", "fr": "Non", "phonetic": "La"},
    {
      "ar": "أين الحمام؟",
      "fr": "Où sont les toilettes ?",
      "phonetic": "Ayna al-hammam?",
    },
    {"ar": "كم السعر؟", "fr": "Quel est le prix ?", "phonetic": "Kam as-si'r?"},
    {
      "ar": "أنا لا أفهم",
      "fr": "Je ne comprends pas",
      "phonetic": "Ana la afham",
    },
    {
      "ar": "هل تتكلم الفرنسية؟",
      "fr": "Parles-tu français ?",
      "phonetic": "Hal tatakallam al-faransiyya?",
    },
    {
      "ar": "أنا أتعلم العربية",
      "fr": "J'apprends l'arabe",
      "phonetic": "Ana ata'allam al-'arabiyya",
    },
    {"ar": "ما هذا؟", "fr": "Qu'est-ce que c'est ?", "phonetic": "Ma hatha?"},
    {"ar": "أنا جائع", "fr": "J'ai faim", "phonetic": "Ana ja'i'"},
    {"ar": "أنا عطشان", "fr": "J'ai soif", "phonetic": "'Ana 'atshan"},
    {"ar": "أنا تعبان", "fr": "Je suis fatigué", "phonetic": "'Ana ta'ban"},
    {
      "ar": "هل يمكنك مساعدتي؟",
      "fr": "Peux-tu m'aider ?",
      "phonetic": "'Hal yumkinuka musa'adati?",
    },
    {
      "ar": "أين أستطيع أن أجد...؟",
      "fr": "Où puis-je trouver... ?",
      "phonetic": "Ayna astati'u an ajid...?",
    },
    {
      "ar": "كم الساعة؟",
      "fr": "Quelle heure est-il ?",
      "phonetic": "Kam as-sa'a?",
    },
    {"ar": "أنا آسف", "fr": "Je suis désolé", "phonetic": "'Ana asif"},
    {"ar": "مبروك!", "fr": "Félicitations !", "phonetic": "Mabrouk!"},
    {"ar": "عيد مبارك!", "fr": "Bonne fête !", "phonetic": "'Eid mubarak!"},
    {
      "ar": "كل عام وأنت بخير!",
      "fr": "Bonne année !",
      "phonetic": "Kul 'am wa anta bikhayr!",
    },
    {
      "ar": "صباح الخير",
      "fr": "Bonjour (le matin)",
      "phonetic": "Sabah al-khayr",
    },
    {"ar": "مساء الخير", "fr": "Bonsoir", "phonetic": "Masa' al-khayr"},
    {"ar": "تصبح على خير", "fr": "Bonne nuit", "phonetic": "Tusbih 'ala khayr"},
    {"ar": "أنا أحبك", "fr": "Je t'aime", "phonetic": "'Ana uhibbuka"},
    {
      "ar": "ما شاء الله",
      "fr": "Ce que Dieu a voulu (expression d'admiration)",
      "phonetic": "Ma sha' Allah",
    },
    {
      "ar": "إن شاء الله",
      "fr": "Si Dieu le veut (expression de futur)",
      "phonetic": "'In sha' Allah",
    },
    {
      "ar": "الحمد لله",
      "fr": "Grâce à Dieu (expression de gratitude)",
      "phonetic": "Alhamdulillah",
    },
    {
      "ar": "بسم الله",
      "fr": "Au nom de Dieu (avant de commencer quelque chose)",
      "phonetic": "Bismillah",
    },
    {
      "ar": "السلام عليكم",
      "fr": "Que la paix soit sur vous (salutation)",
      "phonetic": "As-salamu alaykum",
    },
    {
      "ar": "وعليكم السلام",
      "fr": "Et que la paix soit sur vous aussi (réponse à la salutation)",
      "phonetic": "Wa alaykum as-salam",
    },
    {"ar": "مرحبا", "fr": "Salut / Bonjour", "phonetic": "Marhaban"},
    {"ar": "أهلاً وسهلاً", "fr": "Bienvenue", "phonetic": "'Ahlan wa sahlan"},
    {
      "ar": "كيف يمكنني الوصول إلى...؟",
      "fr": "Comment puis-je arriver à... ?",
      "phonetic": "Kayfa yumkinuni al-wusul ila...?",
    },
    {
      "ar": "هل يمكنك التحدث ببطء؟",
      "fr": "Peux-tu parler lentement ?",
      "phonetic": "'Hal yumkinuka at-tahadduth bibt'?",
    },
    {
      "ar": "ماذا تعمل؟",
      "fr": "Que fais-tu dans la vie ?",
      "phonetic": "Matha ta'mal?",
    },
    {"ar": "أنا طالب", "fr": "Je suis étudiant", "phonetic": "'Ana talib"},
    {
      "ar": "أنا أعمل في...",
      "fr": "Je travaille dans...",
      "phonetic": "'Ana a'mal fi...",
    },
    {"ar": "هل تحب...؟", "fr": "Aimes-tu... ?", "phonetic": "'Hal tuhibb...?"},
    {
      "ar": "نعم، أحب...",
      "fr": "Oui, j'aime...",
      "phonetic": "Na'am, uhibb...",
    },
    {
      "ar": "لا، لا أحب...",
      "fr": "Non, je n'aime pas...",
      "phonetic": "La, la uhibb...",
    },
    {
      "ar": "ما هي هواياتك؟",
      "fr": "Quels sont tes hobbies ?",
      "phonetic": "Ma hiya hiwayatak?",
    },
    {
      "ar": "هواياتي هي...",
      "fr": "Mes hobbies sont...",
      "phonetic": "Hiwayati hiya...",
    },
    {
      "ar": "هل لديك إخوة أو أخوات؟",
      "fr": "As-tu des frères ou sœurs ?",
      "phonetic": "'Hal ladayka ikhwa aw akhawat?",
    },
    {
      "ar": "نعم، لدي...",
      "fr": "Oui, j'ai...",
      "phonetic": "Na'am, ladayya...",
    },
    {
      "ar": "لا، ليس لدي إخوة أو أخوات",
      "fr": "Non, je n'ai pas de frères ou sœurs",
      "phonetic": "La, laysa ladayya ikhwa aw akhawat",
    },
    {"ar": "أين تسكن؟", "fr": "Où habites-tu ?", "phonetic": "Ayna taskun?"},
    {"ar": "أسكن في...", "fr": "J'habite à...", "phonetic": "Askunu fi..."},
    {
      "ar": "هل تحب السفر؟",
      "fr": "Aimes-tu voyager ?",
      "phonetic": "'Hal tuhibb as-safar?",
    },
    {
      "ar": "نعم، أحب السفر",
      "fr": "Oui, j'aime voyager",
      "phonetic": "Na'am, uhibb as-safar",
    },
    {
      "ar": "لا، لا أحب السفر",
      "fr": "Non, je n'aime pas voyager",
      "phonetic": "La, la uhibb as-safar",
    },
    {
      "ar": "ما هو طعامك المفضل؟",
      "fr": "Quel est ton plat préféré ?",
      "phonetic": "Ma huwa ta'amuka al-mufaddal?",
    },
    {
      "ar": "طعمي المفضل هو...",
      "fr": "Mon plat préféré est...",
      "phonetic": "Ta'ami al-mufaddal huwa...",
    },
    {
      "ar": "هل تمارس الرياضة؟",
      "fr": "Fais-tu du sport ?",
      "phonetic": "'Hal tumaris ar-riyada?",
    },
    {
      "ar": "نعم، أمارس...",
      "fr": "Oui, je fais...",
      "phonetic": "Na'am, umaris...",
    },
    {
      "ar": "لا، لا أمارس الرياضة",
      "fr": "Non, je ne fais pas de sport",
      "phonetic": "La, la umaris ar-riyada",
    },
    {
      "ar": "ما هو فيلمك المفضل؟",
      "fr": "Quel est ton film préféré ?",
      "phonetic": "Ma huwa filmuka al-mufaddal?",
    },
    {
      "ar": "فيلمي المفضل هو...",
      "fr": "Mon film préféré est...",
      "phonetic": "Filmi al-mufaddal huwa...",
    },
    {
      "ar": "هل تحب القراءة؟",
      "fr": "Aimes-tu lire ?",
      "phonetic": "'Hal tuhibb al-qira'a?",
    },
    {
      "ar": "نعم، أحب القراءة",
      "fr": "Oui, j'aime lire",
      "phonetic": "Na'am, uhibb al-qira'a",
    },
    {
      "ar": "لا، لا أحب القراءة",
      "fr": "Non, je n'aime pas lire",
      "phonetic": "La, la uhibb al-qira'a",
    },
    {
      "ar": "ما هي الموسيقى التي تحبها؟",
      "fr": "Quel genre de musique aimes-tu ?",
      "phonetic": "Ma hiya al-musiqa allati tuhibbuha?",
    },
    {
      "ar": "أحب الموسيقى...",
      "fr": "J'aime la musique...",
      "phonetic": "'Uhibb al-musiqa...",
    },
    {
      "ar": "لا أحب الموسيقى",
      "fr": "Je n'aime pas la musique",
      "phonetic": "La uhibb al-musiqa",
    },
    {
      "ar": "هل لديك حيوانات أليفة؟",
      "fr": "As-tu des animaux de compagnie ?",
      "phonetic": "'Hal ladayka hayawanat alifa?",
    },
    {
      "ar": "نعم، لدي...",
      "fr": "Oui, j'ai...",
      "phonetic": "Na'am, ladayya...",
    },
    {
      "ar": "لا، ليس لدي حيوانات أليفة",
      "fr": "Non, je n'ai pas d'animaux de compagnie",
      "phonetic": "La, laysa ladayya hayawanat alifa",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Expressions courantes"),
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
        child: ListView.builder(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
          itemCount: expressions.length,
          itemBuilder: (context, index) {
            final item = expressions[index];
            return Container(
              margin: const EdgeInsets.symmetric(vertical: 8),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.teal.shade300, Colors.teal.shade500],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: Colors.teal.shade200.withOpacity(0.6),
                    blurRadius: 8,
                    offset: Offset(3, 5),
                  ),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 12,
                  horizontal: 20,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      item["ar"]!,
                      textAlign: TextAlign.left,
                      style: const TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        height: 1.3,
                      ),
                    ),
                    if (item["phonetic"] != null) ...[
                      const SizedBox(height: 6),
                      Text(
                        item["phonetic"]!,
                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.white60,
                        ),
                        textAlign: TextAlign.right,
                      ),
                    ],
                    const SizedBox(height: 6),
                    Text(
                      item["fr"]!,
                      style: const TextStyle(
                        fontSize: 20,
                        color: Colors.white70,
                        fontStyle: FontStyle.italic,
                      ),
                      textAlign: TextAlign.left,
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
