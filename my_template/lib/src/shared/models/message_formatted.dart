// To parse this JSON data, do
//
//     final messageFormated = messageFormatedFromJson(jsonString);

import 'dart:convert';

MessageFormated messageFormatedFromJson(String str) => MessageFormated.fromJson(json.decode(str));

String messageFormatedToJson(MessageFormated data) => json.encode(data.toJson());

class MessageFormated {
  String? date;
  List<Message>? message;

  MessageFormated({
    this.date,
    this.message,
  });

  MessageFormated copyWith({
    String? date,
    List<Message>? message,
  }) =>
      MessageFormated(
        date: date ?? this.date,
        message: message ?? this.message,
      );

  factory MessageFormated.fromJson(Map<String, dynamic> json) => MessageFormated(
    date: json["date"],
    message: json["message"] == null ? [] : List<Message>.from(json["message"]!.map((x) => Message.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "date": date,
    "message": message == null ? [] : List<dynamic>.from(message!.map((x) => x.toJson())),
  };
}

class Message {
  dynamic groupId;
  String? senderName;
  String? senderProfilePhoto;
  String? senderRole;
  String? messageType;
  String? message;
  String? fileUrl;
  String? fileSize;
  String? fileType;
  bool? reply;
  dynamic replyReferenceId;
  dynamic replyReferenceMessage;
  dynamic replyReferenceSender;
  dynamic replyReferenceMessageType;
  DateTime? createdAt;
  int? messageId;
  int? senderId;

  Message({
    this.groupId,
    this.senderName,
    this.senderProfilePhoto,
    this.senderRole,
    this.messageType,
    this.message,
    this.fileUrl,
    this.fileSize,
    this.fileType,
    this.reply,
    this.replyReferenceId,
    this.replyReferenceMessage,
    this.replyReferenceSender,
    this.replyReferenceMessageType,
    this.createdAt,
    this.messageId,
    this.senderId,
  });

  Message copyWith({
    dynamic groupId,
    String? senderName,
    String? senderProfilePhoto,
    String? senderRole,
    String? messageType,
    String? message,
    String? fileUrl,
    String? fileSize,
    String? fileType,
    bool? reply,
    dynamic replyReferenceId,
    dynamic replyReferenceMessage,
    dynamic replyReferenceSender,
    dynamic replyReferenceMessageType,
    DateTime? createdAt,
    int? messageId,
    int? senderId,
  }) =>
      Message(
        groupId: groupId ?? this.groupId,
        senderName: senderName ?? this.senderName,
        senderProfilePhoto: senderProfilePhoto ?? this.senderProfilePhoto,
        senderRole: senderRole ?? this.senderRole,
        messageType: messageType ?? this.messageType,
        message: message ?? this.message,
        fileUrl: fileUrl ?? this.fileUrl,
        fileSize: fileSize ?? this.fileSize,
        fileType: fileType ?? this.fileType,
        reply: reply ?? this.reply,
        replyReferenceId: replyReferenceId ?? this.replyReferenceId,
        replyReferenceMessage: replyReferenceMessage ?? this.replyReferenceMessage,
        replyReferenceSender: replyReferenceSender ?? this.replyReferenceSender,
        replyReferenceMessageType: replyReferenceMessageType ?? this.replyReferenceMessageType,
        createdAt: createdAt ?? this.createdAt,
        messageId: messageId ?? this.messageId,
          senderId:senderId?? this.senderId
      );

  factory Message.fromJson(Map<String, dynamic> json) => Message(
    groupId: json["group_id"],
    senderName: json["sender_name"],
    senderProfilePhoto: json["sender_profile_photo"],
    senderRole: json["sender_role"],
    messageType: json["message_type"],
    message: json["message"],
    fileUrl: json["file_url"],
    fileSize: json["file_size"],
    fileType: json["file_type"],
    reply: json["reply"],
    replyReferenceId: json["reply_reference_id"],
    replyReferenceMessage: json["reply_reference_message"],
    replyReferenceSender: json["reply_reference_sender"],
    replyReferenceMessageType: json["reply_reference_message_type"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    messageId: json["message_id"],
    senderId: json["sender_id"],
  );

  Map<String, dynamic> toJson() => {
    "group_id": groupId,
    "sender_name": senderName,
    "sender_profile_photo": senderProfilePhoto,
    "sender_role": senderRole,
    "message_type": messageType,
    "message": message,
    "file_url": fileUrl,
    "file_size": fileSize,
    "file_type": fileType,
    "reply": reply,
    "reply_reference_id": replyReferenceId,
    "reply_reference_message": replyReferenceMessage,
    "reply_reference_sender": replyReferenceSender,
    "reply_reference_message_type": replyReferenceMessageType,
    "created_at": createdAt?.toIso8601String(),
    "message_id": messageId,
  };
}
