import 'package:flutter/material.dart';
import 'call_page.dart';

class IncomingCallPage extends StatelessWidget {
  final String channelId;
  final String callerId;

  const IncomingCallPage({
    super.key,
    required this.channelId,
    required this.callerId,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black87,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text("Incoming Call from $callerId",
                style: const TextStyle(color: Colors.white, fontSize: 18)),
            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (_) => CallPage(
                          channelId: channelId,
                          receiverId: callerId,
                        ),
                      ),
                    );
                  },
                  child: const Text("Accept"),
                ),
                const SizedBox(width: 20),
                ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text("Reject"),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
