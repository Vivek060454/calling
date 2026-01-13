import 'package:agora_rtc_engine/agora_rtc_engine.dart';

class AgoraService {
  late RtcEngine _engine;

  Future<RtcEngine> initAgora() async {
    _engine = createAgoraRtcEngine();
    await _engine.initialize(RtcEngineContext(appId: "0520ea02b606437c9a2003906a35221a"));
    await _engine.enableVideo();
    await _engine.startPreview();
    return _engine;
  }

  Future<void> joinChannel(String channelId) async {
    await _engine.joinChannel(
      token: "007eJxTYNCbGvxqf6b2fLZgzy8RvzonPn53rLxVeFes44oM9/s3utcoMBiYGhmkJhoYJZkZmJkYmydbJhoZGBhbGpglGpsaGRkm+vXvymgIZGQICW5jZWSAQBCfhSE5MSeHgQEAiYkfnA==",
      channelId: channelId,
      uid: 0,
      options: const ChannelMediaOptions(),
    );
  }

  RtcEngine get engine => _engine;
}
