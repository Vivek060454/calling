import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../call_controller.dart';
import 'incoming_call_page.dart';

class HomePage extends StatelessWidget {
  final TextEditingController _receiverController = TextEditingController();

  HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final callController = Provider.of<CallController>(context);
    callController.listenForCalls();

    if (callController.incomingCall != null) {
      final call = callController.incomingCall!;
      return IncomingCallPage(
        channelId: call.channelId,
        callerId: call.callerId,
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text("Video Call App")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: _receiverController,
              decoration: const InputDecoration(labelText: "Enter Receiver ID"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                callController.makeCall(_receiverController.text.trim());
              },
              child: const Text("Call"),
            ),
          ],
        ),
      ),
    );
  }
}
