import 'user_model.dart';

/// Модель друга
class FriendModel {
  final String id;
  final UserModel user;
  final DateTime addedAt;
  final bool isAccepted;

  FriendModel({
    required this.id,
    required this.user,
    required this.addedAt,
    this.isAccepted = false,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user': user.toJson(),
      'addedAt': addedAt.toIso8601String(),
      'isAccepted': isAccepted,
    };
  }

  factory FriendModel.fromJson(Map<String, dynamic> json) {
    return FriendModel(
      id: json['id'] as String,
      user: UserModel.fromJson(json['user'] as Map<String, dynamic>),
      addedAt: DateTime.parse(json['addedAt'] as String),
      isAccepted: json['isAccepted'] as bool? ?? false,
    );
  }
}

