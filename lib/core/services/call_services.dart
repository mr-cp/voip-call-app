import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:voip_call/model/call_model.dart';

final _firestore = FirebaseFirestore.instance;

Future<void> createCall(CallModel call) async {
  await _firestore
      .collection('calls')
      .doc(call.callerId)
      .set(call.toMap());
}

Stream<CallModel?> listenIncomingCall(String userId) {
  return _firestore
      .collection('calls')
      .where('receiverId', isEqualTo: userId)
      .snapshots()
      .map((snapshot) {
        if (snapshot.docs.isEmpty) return null;
        return CallModel.fromMap(snapshot.docs.first.data());
      });
}

Future<void> acceptCall(String callerId, String answer) async {
  await _firestore.collection('calls').doc(callerId).update({
    'answer': answer,
    'isAccepted': true,
  });
}