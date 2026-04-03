import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'signaling_service.dart';

class FirestoreSignalingService implements SignalingService {
  final _firestore = FirebaseFirestore.instance;

  @override
  Future<String> createCall({
    required String caller,
    required String callee,
    required RTCSessionDescription offer,
  }) async {
    final doc = _firestore.collection('calls').doc();

    await doc.set({
      'caller': caller,
      'callee': callee,
      'status': 'ringing',
      'offer': offer.toMap(),
      'createdAt': FieldValue.serverTimestamp(),
    });

    return doc.id;
  }

  @override
  Future<void> sendAnswer({
    required String callId,
    required RTCSessionDescription answer,
  }) async {
    await _firestore.collection('calls').doc(callId).update({
      'answer': answer.toMap(),
      'status': 'accepted',
    });
  }

  @override
  Future<void> sendIceCandidate({
    required String callId,
    required RTCIceCandidate candidate,
    required String from,
  }) async {
    await _firestore
        .collection('calls')
        .doc(callId)
        .collection('candidates')
        .add({
      'candidate': candidate.toMap(),
      'from': from,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  @override
  Stream<Map<String, dynamic>> listenToCall(String callId) {
    return _firestore
        .collection('calls')
        .doc(callId)
        .snapshots()
        .map((doc) => doc.data() ?? {});
  }

  @override
  Stream<List<Map<String, dynamic>>> listenToCandidates(String callId) {
    return _firestore
        .collection('calls')
        .doc(callId)
        .collection('candidates')
        .snapshots()
        .map((snapshot) =>
            snapshot.docs.map((doc) => doc.data()).toList());
  }

  @override
  Future<void> updateCallStatus(String callId, String status) async {
    await _firestore.collection('calls').doc(callId).update({
      'status': status,
    });
  }
}