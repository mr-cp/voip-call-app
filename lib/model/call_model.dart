class CallModel {
  final String callerId;
  final String receiverId;
  final String offer;
  final String answer;
  final bool isAccepted;

  CallModel({
    required this.callerId,
    required this.receiverId,
    this.offer = '',
    this.answer = '',
    this.isAccepted = false,
  });

  Map<String, dynamic> toMap() => {
    'callerId': callerId,
    'receiverId': receiverId,
    'offer': offer,
    'answer': answer,
    'isAccepted': isAccepted,
  };

  factory CallModel.fromMap(Map<String, dynamic> map) {
    return CallModel(
      callerId: map['callerId'],
      receiverId: map['receiverId'],
      offer: map['offer'] ?? '',
      answer: map['answer'] ?? '',
      isAccepted: map['isAccepted'] ?? false,
    );
  }
}