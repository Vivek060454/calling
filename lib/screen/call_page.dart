import 'package:flutter/material.dart';
import 'package:agora_rtc_engine/agora_rtc_engine.dart';
import '../service/agora_service.dart';

class CallPage extends StatefulWidget {
  final String channelId;
  final String receiverId;

  const CallPage({super.key, required this.channelId, required this.receiverId});

  @override
  State<CallPage> createState() => _CallPageState();
}

class _CallPageState extends State<CallPage> {
  final AgoraService _agoraService = AgoraService();
  int? _remoteUid;
  RtcEngine? _engine; // 👈 nullable, not late

  @override
  void initState() {
    super.initState();
    _initAgora();
  }

  Future<void> _initAgora() async {
    _engine = createAgoraRtcEngine(); // 👈 initialize
    await _engine!.initialize(const RtcEngineContext(
      appId: "0520ea02b606437c9a2003906a35221a", // replace with your APP ID
    ));

    await _engine!.enableVideo();
    await _engine!.startPreview();

    _engine!.registerEventHandler(RtcEngineEventHandler(
      onJoinChannelSuccess: (connection, elapsed) {
        debugPrint("✅ Joined channel: ${connection.channelId}");
      },
      onUserJoined: (connection, remoteUid, elapsed) {
        debugPrint("👤 Remote user joined: $remoteUid");
      },
      onUserOffline: (connection, remoteUid, reason) {
        debugPrint("❌ Remote user left: $remoteUid");
      },
    ));

    await _engine!.joinChannel(
      token: "", // if using token server, pass token here
      channelId: widget.channelId,
      uid: 0,
      options: const ChannelMediaOptions(),
    );

    setState(() {}); // refresh UI once engine is ready
  }
  @override
  void dispose() {
    _engine?.leaveChannel();
    _engine?.release();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Center(
            child: _remoteUid != null
                ? AgoraVideoView(
              controller: VideoViewController.remote(
                rtcEngine: _engine!,
                canvas: VideoCanvas(uid: _remoteUid),
                connection: RtcConnection(channelId: widget.channelId),
              ),
            )
                : const Text("Waiting for user..."),
          ),
          Align(
            alignment: Alignment.topLeft,
            child: SizedBox(
              width: 120,
              height: 160,
              child: AgoraVideoView(
                controller: VideoViewController(
                  rtcEngine: _engine!,
                  canvas: const VideoCanvas(uid: 0),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
