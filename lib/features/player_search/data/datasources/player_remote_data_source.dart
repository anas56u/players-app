import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:players_app/features/player_search/data/models/player_model.dart';

abstract class IPlayerRemoteDataSource {
  Future<PlayerModel> getPlayerByName(String name);
}

class PlayerRemoteDataSourceImpl implements IPlayerRemoteDataSource {
  final http.Client client; 

  PlayerRemoteDataSourceImpl({required this.client});

  @override
  Future<PlayerModel> getPlayerByName(String name) async {
    final url = Uri.parse('https://api.football-data.org/v2/players?name=$name');
    
    final response = await client.get(
      url,
      headers: {'Content-Type': 'application/json'},
    );

    if (response.statusCode == 200) {
      final jsonMap = json.decode(response.body);
      return PlayerModel.fromJson(jsonMap);
    } else {
      throw Exception('فشل في جلب بيانات اللاعب من الخادم');
    }
  }
}