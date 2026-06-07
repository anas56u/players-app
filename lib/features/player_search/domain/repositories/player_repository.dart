import 'package:dartz/dartz.dart';
import 'package:players_app/core/errors/Failure.dart' show Failure;
import 'package:players_app/features/player_search/domain/entities/player_entity.dart';

abstract class IPlayerRepository {
  /// تبحث عن لاعب بواسطة اسمه
  /// تعود إما بـ [Failure] في حال حدوث خطأ، أو [PlayerEntity] في حال النجاح
  Future<Either<Failure, PlayerEntity>> getPlayerByName(String name);
}