import 'package:beni_suif_firebase/auth_service.dart';
import 'package:beni_suif_firebase/models/user_status.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';

class DbSService {
  DbSService._();

  final DatabaseReference _ref = FirebaseDatabase.instance.ref();
  final connectedRef = FirebaseDatabase.instance.ref(".info/connected");
  static final DbSService instance = DbSService._();

  void setOnline() {
    final uid = AuthService.instance.currentUser()!.uid;
    final presenceRef = _ref.child('presence').child(uid);
    print(presenceRef.path);
    connectedRef.onValue.listen((event) {
      final connected = event.snapshot.value as bool? ?? false;
      print('is Connected $connected');
      if (connected) {
        // Prepare the onDisconnect operation
        presenceRef.onDisconnect().set({
          'isOnline': false,
          'last_seen': ServerValue.timestamp,
        });

        // Set the user as online now
        presenceRef.set({'isOnline': true, 'last_seen': ServerValue.timestamp});
      }
    });
  }

  void setOffline(String uid) {
    _ref.child('presence').child(uid).set({
      'isOnline': false,
      'last_seen': ServerValue.timestamp,
    });
  }

  Stream<DatabaseEvent> watchPresence() {
    User? user = AuthService.instance.currentUser();
    if (user == null) return const Stream.empty();
    return _ref.child('presence').child(user.uid).onValue;
  }
}
