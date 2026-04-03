import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:voip_call/screen/controller/call_controller.dart';

class DialScreen extends ConsumerWidget {
  const DialScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = ref.read(callControllerProvider.notifier);

    return Scaffold(
      appBar: AppBar(title: const Text("Dial")),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            controller.startCall("userB");
          },
          child: const Text("Call User B"),
        ),
      ),
    );
  }
}