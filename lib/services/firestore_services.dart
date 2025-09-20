import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreServices {
  static final ref = FirebaseFirestore.instance.collection('exercises');
}
