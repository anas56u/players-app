import 'package:players_app/features/player_search/domain/entities/player_entity.dart';

class PlayerModel extends PlayerEntity {
  PlayerModel({
    required super.name,
    required super.number,
    required super.position,
    required super.imageUrl,
  });

  factory PlayerModel.fromJson(Map<String, dynamic> json) {
    return PlayerModel(
      name: json['player_name'] ?? 'غير معروف',
      number: json['jersey_number'] ?? 0,
      position: json['position'] ?? 'غير محدد',
      imageUrl: json['image_url'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'player_name': name,
      'jersey_number': number,
      'position': position,
      'image_url': imageUrl,
    };
  }
}