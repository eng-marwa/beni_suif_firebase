import 'package:beni_suif_firebase/auth_service.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'models/app_user.dart';

class StorageService {
  StorageService._();

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  static final StorageService instance = StorageService._();

  Future<void> saveUserData(AppUser user) async {
    try {
      await _firestore.collection('users').doc(user.uid).set(user.toJson());
      print('Saved');
    } on FirebaseException catch (e) {
      print('${e.code}, ${e.message}');
    }
  }

  Future<AppUser?> getUserData() async {
    try {
      final uid = AuthService.instance.currentUser()!.uid;
      DocumentSnapshot snapshot = await _firestore
          .collection('users')
          .doc(uid)
          .get();
      final data = snapshot.data() as Map<String, dynamic>;
      // print('data $data');
      // print('data ${data.runtimeType}');
      return AppUser.fromJson(data);
    } on FirebaseException catch (e) {
      print('${e.code} ${e.message}');
    }
  }
}
