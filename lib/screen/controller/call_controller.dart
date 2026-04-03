import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:voip_call/core/services/notification/fcm_service.dart';
import 'package:voip_call/model/call_model.dart';

import '../../core/services/webrtc/webrtc_service_impl.dart';
import '../../core/services/signaling/firestore_signaling_service.dart';

final callControllerProvider = StateNotifierProvider<CallController, CallState>(
  (ref) {
    return CallController();
  },
);

enum CallStatus { idle, calling, ringing, connected, ended }

class CallState {
  final CallStatus status;
  final String? callId;

  CallState({required this.status, this.callId});

  CallState copyWith({CallStatus? status, String? callId}) {
    return CallState(
      status: status ?? this.status,
      callId: callId ?? this.callId,
    );
  }
}

class CallController extends StateNotifier<CallState> {
  CallController() : super(CallState(status: CallStatus.idle));

  final _webrtc = WebRTCServiceImpl();
  final _signaling = FirestoreSignalingService();
  final _fcm = FCMService();

  /// init FCM
  void initFCM() {
    _fcm.listenForeground((message) {
      final data = message.data;

      if (data['type'] == 'incoming_call') {
        final callId = data['callId'];

        state = state.copyWith(status: CallStatus.ringing, callId: callId);
      }
    });
  }

  /// 📞 Start Call
  Future<void> startCall(String callee) async {
    await _webrtc.init();

     final offer = await createOffer(); // your WebRTC method

  final call = CallModel(
    callerId: currentUserId,
    receiverId: receiverId,
    offer: offer,
  );

  await CallService().createCall(call);
  }

  /// 📥 Accept Call
  Future<void> acceptCall(String callId) async {
    await _webrtc.init();

    final callData = await _signaling.listenToCall(callId).first;

    final offer = RTCSessionDescription(
      callData['offer']['sdp'],
      callData['offer']['type'],
    );

    await _webrtc.setRemoteDescription(offer);

    final answer = await _webrtc.createAnswer();
    await _webrtc.setLocalDescription(answer);

    await _signaling.sendAnswer(callId: callId, answer: answer);

    state = state.copyWith(status: CallStatus.connected, callId: callId);

    // ICE (callee)
    _webrtc.onIceCandidate((candidate) {
      _signaling.sendIceCandidate(
        callId: callId,
        candidate: candidate,
        from: "callee",
      );
    });

    _signaling.listenToCandidates(callId).listen((candidates) {
      for (var c in candidates) {
        if (c['from'] == "caller") {
          final candidate = RTCIceCandidate(
            c['candidate']['candidate'],
            c['candidate']['sdpMid'],
            c['candidate']['sdpMLineIndex'],
          );
          _webrtc.addCandidate(candidate);
        }
      }
    });
  }

  /// ❌ End Call (VERY IMPORTANT)
  Future<void> endCall() async {
    if (state.callId != null) {
      await _signaling.updateCallStatus(state.callId!, "ended");
    }

    await _webrtc.dispose();

    state = CallState(status: CallStatus.idle);
  }
}
