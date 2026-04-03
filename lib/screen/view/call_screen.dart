import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:voip_call/screen/controller/call_controller.dart';

class CallScreen extends ConsumerWidget {
  const CallScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(callControllerProvider);
    final controller = ref.read(callControllerProvider.notifier);

    return Scaffold(
      appBar: AppBar(title: const Text("Call")),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("Status: ${state.status}"),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: controller.endCall,
            child: const Text("End Call"),
          ),
        ],
      ),
    );
  }
}