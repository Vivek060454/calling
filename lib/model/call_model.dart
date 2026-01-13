class CallModel {
  final String callerId;
  final String receiverId;
  final String channelId;
  final bool isActive;

  CallModel({
    required this.callerId,
    required this.receiverId,
    required this.channelId,
    required this.isActive,
  });

  Map<String, dynamic> toMap() {
    return {
      "callerId": callerId,
      "receiverId": receiverId,
      "channelId": channelId,
      "isActive": isActive,
    };
  }

  factory CallModel.fromMap(Map<String, dynamic> map) {
    return CallModel(
      callerId: map["callerId"],
      receiverId: map["receiverId"],
      channelId: map["channelId"],
      isActive: map["isActive"] ?? false,
    );
  }
}
