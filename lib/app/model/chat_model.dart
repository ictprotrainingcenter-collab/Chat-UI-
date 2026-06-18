class ChatModel {
  final int id;
  final String imageUrl;
  final String username;
  final String text;
  final String hours;
  final int? unread;
  final bool isActive;

  ChatModel({
    required this.id,
    required this.imageUrl,
    required this.username,
    required this.text,
    required this.hours,
    required this.isActive,
    this.unread,
  });
}
