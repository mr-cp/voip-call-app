import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:voip_call/screen/controller/call_controller.dart';

class IncomingCallScreen extends ConsumerWidget {
  const IncomingCallScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = ref.read(callControllerProvider.notifier);
    final state = ref.watch(callControllerProvider);

    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text("Incoming Call 📞"),
          const SizedBox(height: 20),

          ElevatedButton(
            onPressed: () {
              controller.acceptCall(state.callId!);
            },
            child: const Text("Accept"),
          ),

          ElevatedButton(
            onPressed: () {
              controller.endCall();
            },
            child: const Text("Reject"),
          ),
        ],
      ),
    );
  }
}