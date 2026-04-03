import 'package:flutter_webrtc/flutter_webrtc.dart';

abstract class SignalingService {
  Future<String> createCall({
    required String caller,
    required String callee,
    required RTCSessionDescription offer,
  });

  Future<void> sendAnswer({
    required String callId,
    required RTCSessionDescription answer,
  });

  Future<void> sendIceCandidate({
    required String callId,
    required RTCIceCandidate candidate,
    required String from,
  });

  Stream<Map<String, dynamic>> listenToCall(String callId);

  Stream<List<Map<String, dynamic>>> listenToCandidates(String callId);

  Future<void> updateCallStatus(String callId, String status);
}