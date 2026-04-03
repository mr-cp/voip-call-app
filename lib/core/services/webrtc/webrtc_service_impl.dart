import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'webrtc_service.dart';
import 'models/rtc_config.dart';

class WebRTCServiceImpl implements WebRTCService {
  RTCPeerConnection? _peerConnection;
  MediaStream? _localStream;

  @override
  Future<void> init() async {
    // 1. Create PeerConnection
    _peerConnection = await createPeerConnection(
      RTCConfig.configuration,
    );

    // 2. Get microphone stream
    _localStream = await navigator.mediaDevices.getUserMedia({
      'audio': true,
      'video': false,
    });

    // 3. Attach audio tracks
    for (var track in _localStream!.getTracks()) {
      _peerConnection!.addTrack(track, _localStream!);
    }
  }

  @override
  Future<RTCSessionDescription> createOffer() async {
    final offer = await _peerConnection!.createOffer();
    return offer;
  }

  @override
  Future<RTCSessionDescription> createAnswer() async {
    final answer = await _peerConnection!.createAnswer();
    return answer;
  }

  @override
  Future<void> setLocalDescription(RTCSessionDescription sdp) async {
    await _peerConnection!.setLocalDescription(sdp);
  }

  @override
  Future<void> setRemoteDescription(RTCSessionDescription sdp) async {
    await _peerConnection!.setRemoteDescription(sdp);
  }

  @override
  void onIceCandidate(Function(RTCIceCandidate candidate) callback) {
    _peerConnection!.onIceCandidate = (candidate) {
      callback(candidate);
        };
  }

  @override
  void addCandidate(RTCIceCandidate candidate) {
    _peerConnection!.addCandidate(candidate);
  }

  @override
  Future<void> dispose() async {
    await _localStream?.dispose();
    await _peerConnection?.close();
    _peerConnection = null;
  }
}