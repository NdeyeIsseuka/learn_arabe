import 'package:flutter/material.dart';

class AlphabetPage extends StatelessWidget {
  final List<Map<String, String>> alphabet = [
    {"letter": "ا", "name": "Alif", "sound": "[a]"},
    {"letter": "ب", "name": "Ba", "sound": "[b]"},
    {"letter": "ت", "name": "Ta", "sound": "[t]"},
    {"letter": "ث", "name": "Tha", "sound": "[th] (comme dans think)"},
    {"letter": "ج", "name": "Jim", "sound": "[j] (comme dans jam)"},
    {"letter": "ح", "name": "Ha", "sound": "[h] (souffle fort)"},
    {"letter": "خ", "name": "Kha", "sound": "[kh] (gutturale)"},
    {"letter": "د", "name": "Dal", "sound": "[d]"},
    {"letter": "ذ", "name": "Dhal", "sound": "[dh] (comme dans this)"},
    {"letter": "ر", "name": "Ra", "sound": "[r] roulé"},
    {"letter": "ز", "name": "Zay", "sound": "[z]"},
    {"letter": "س", "name": "Sin", "sound": "[s]"},
    {"letter": "ش", "name": "Shin", "sound": "[sh]"},
    {"letter": "ص", "name": "Sad", "sound": "[sˤ] emphatique"},
    {"letter": "ض", "name": "Dad", "sound": "[dˤ] emphatique"},
    {"letter": "ط", "name": "Ta’", "sound": "[tˤ] emphatique"},
    {"letter": "ظ", "name": "Za’", "sound": "[dhˤ] emphatique"},
    {"letter": "ع", "name": "Ayn", "sound": "[ʕ] (gutturale)"},
    {"letter": "غ", "name": "Ghayn", "sound": "[gh] (r grasseyé)"},
    {"letter": "ف", "name": "Fa", "sound": "[f]"},
    {"letter": "ق", "name": "Qaf", "sound": "[q] (k gutturale)"},
    {"letter": "ك", "name": "Kaf", "sound": "[k]"},
    {"letter": "ل", "name": "Lam", "sound": "[l]"},
    {"letter": "م", "name": "Mim", "sound": "[m]"},
    {"letter": "ن", "name": "Nun", "sound": "[n]"},
    {"letter": "ه", "name": "Ha", "sound": "[h] doux"},
    {"letter": "و", "name": "Waw", "sound": "[w] ou [ou]"},
    {"letter": "ي", "name": "Ya", "sound": "[y] ou [i]"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Alphabet Arabe")),
      body: ListView.builder(
        itemCount: alphabet.length,
        itemBuilder: (context, index) {
          final item = alphabet[index];
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            elevation: 6,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                gradient: LinearGradient(
                  colors: [Colors.teal.shade200, Colors.teal.shade400],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: Colors.white70,
                  child: Text(
                    item["letter"]!,
                    style: const TextStyle(fontSize: 24, color: Colors.teal),
                  ),
                ),
                title: Text(
                  item["name"]!,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                subtitle: Text(
                  item["sound"]!,
                  style: const TextStyle(fontSize: 16, color: Colors.white70),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
