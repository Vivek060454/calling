import 'package:calling/service/firebase_service.dart';
import 'package:flutter/material.dart';
import 'model/call_model.dart';

class CallController with ChangeNotifier {
  final FirebaseService _firebaseService = FirebaseService();

  CallModel? _incomingCall;
  CallModel? get incomingCall => _incomingCall;

  void listenForCalls() {
    _firebaseService.listenForIncomingCalls().listen((call) {
      if (call != null && call.isActive) {
        _incomingCall = call;
        notifyListeners();
      }
    });
  }

  Future<void> makeCall(String receiverId) async {
    await _firebaseService.makeCall(receiverId);
  }

  Future<void> endCall(String receiverId) async {
    await _firebaseService.endCall(receiverId);
    _incomingCall = null;
    notifyListeners();
  }
}
