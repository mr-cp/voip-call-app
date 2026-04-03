import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:voip_call/screen/controller/call_controller.dart';
import 'package:voip_call/screen/view/incoming_call_screen.dart';
import 'dial_screen.dart';
import 'call_screen.dart';

class RootScreen extends ConsumerWidget {
  const RootScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(callControllerProvider);

    switch (state.status) {
      case CallStatus.idle:
        return const DialScreen();

      case CallStatus.ringing:
        return const IncomingCallScreen();

      case CallStatus.calling:
      case CallStatus.connected:
        return const CallScreen();

      default:
        return const DialScreen();
    }
  }
}
