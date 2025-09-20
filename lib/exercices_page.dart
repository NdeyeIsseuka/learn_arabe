import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ExercicesPage extends StatefulWidget {
  const ExercicesPage({super.key});
  @override
  _ExercicesPageState createState() => _ExercicesPageState();
}

class _ExercicesPageState extends State<ExercicesPage> {
  final CollectionReference exercicesCollection = FirebaseFirestore.instance
      .collection('exercices');

  int currentIndex = 0;
  String? selectedOption;
  bool showResult = false;
  List<QueryDocumentSnapshot>? exercicesDocs;

  @override
  void initState() {
    super.initState();
    // Récupérer les données Firestore
    exercicesCollection.get().then((snapshot) {
      setState(() {
        exercicesDocs = snapshot.docs;
        currentIndex = 0;
        selectedOption = null;
        showResult = false;
      });
    });
  }

  void checkAnswer() {
    setState(() {
      showResult = true;
    });
  }

  void nextQuestion() {
    setState(() {
      currentIndex++;
      selectedOption = null;
      showResult = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (exercicesDocs == null || exercicesDocs!.isEmpty) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final questionDoc = exercicesDocs![currentIndex];
    final questionData = questionDoc.data() as Map<String, dynamic>;

    return Scaffold(
      appBar: AppBar(title: const Text("Exercices")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                questionData['question'],
                style: const TextStyle(fontSize: 22),
              ),
              const SizedBox(height: 20),
              ...List<Widget>.from(
                (questionData['options'] as List<dynamic>).map(
                  (option) => RadioListTile<String>(
                    title: Text(option),
                    value: option,
                    groupValue: selectedOption,
                    onChanged: showResult
                        ? null
                        : (value) {
                            setState(() {
                              selectedOption = value;
                            });
                          },
                  ),
                ),
              ),
              const SizedBox(height: 20),
              if (!showResult)
                ElevatedButton(
                  onPressed: selectedOption != null ? checkAnswer : null,
                  child: const Text("Valider"),
                ),
              if (showResult)
                Text(
                  selectedOption == questionData['answer']
                      ? "✅ Bonne réponse !"
                      : "❌ Mauvaise réponse. La bonne réponse est : ${questionData['answer']}",
                  style: TextStyle(
                    fontSize: 18,
                    color: selectedOption == questionData['answer']
                        ? Colors.green
                        : Colors.red,
                  ),
                ),
              if (showResult && currentIndex < exercicesDocs!.length - 1)
                TextButton(
                  onPressed: nextQuestion,
                  child: const Text("Question suivante"),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
