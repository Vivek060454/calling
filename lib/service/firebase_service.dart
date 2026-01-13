import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../model/call_model.dart';

class FirebaseService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  String? get currentUserId => _auth.currentUser?.uid;

  // String get currentUserId => _auth.currentUser?.uid??"";

  /// ✅ Sign up user
  Future<User?> signUp(String email, String password, String name) async {
    UserCredential result = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    User? user = result.user;
    if (user != null) {
      await _db.collection("users").doc(user.uid).set({
        "name": name,
        "email": email,
        "uid": user.uid,
        "fcmToken": "",
      });
    }
    return user;
  }

  /// ✅ Login user
  Future<User?> login(String email, String password) async {
    UserCredential result = await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    return result.user;
  }

  /// ✅ Logout
  Future<void> logout() async {
    await _auth.signOut();
  }

  /// ✅ Make a call (store call doc for receiver)
  Future<void> makeCall(String receiverId) async {
    final channelId = DateTime.now().millisecondsSinceEpoch.toString();

    CallModel call = CallModel(
      callerId: currentUserId??"",
      receiverId: receiverId,
      channelId: channelId,
      isActive: true,
    );

    await _db.collection("calls").doc(receiverId).set(call.toMap());
  }


  Stream<CallModel?> listenForIncomingCalls() {
    final uid = currentUserId;
    if (uid == null || uid.isEmpty) {
      // No user logged in yet → return empty stream
      return const Stream.empty();
    }

    return _db.collection("calls").doc(uid).snapshots().map((doc) {
      if (doc.exists) {
        return CallModel.fromMap(doc.data()!);
      }
      return null;
    });
  }


  /// ✅ End call
  Future<void> endCall(String receiverId) async {
    await _db.collection("calls").doc(receiverId).delete();
  }
}
