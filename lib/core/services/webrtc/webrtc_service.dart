import 'package:flutter_webrtc/flutter_webrtc.dart';

abstract class WebRTCService {
  Future<void> init();

  Future<RTCSessionDescription> createOffer();
  Future<RTCSessionDescription> createAnswer();

  Future<void> setLocalDescription(RTCSessionDescription sdp);
  Future<void> setRemoteDescription(RTCSessionDescription sdp);

  void addCandidate(RTCIceCandidate candidate);

  void onIceCandidate(Function(RTCIceCandidate candidate) callback);

  Future<void> dispose();
}