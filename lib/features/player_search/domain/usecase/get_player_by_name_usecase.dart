import 'package:dartz/dartz.dart' show Either, Left;
import 'package:players_app/core/errors/Failure.dart';
import 'package:players_app/features/player_search/domain/entities/player_entity.dart';
import 'package:players_app/features/player_search/domain/repositories/player_repository.dart';

class GetPlayerByNameUseCase {
  final IPlayerRepository repository;

  GetPlayerByNameUseCase(this.repository);

  Future<Either<Failure, PlayerEntity>> execute(String name) async {
    if (name.trim().isEmpty) {
      return Left(InputFailure('اسم اللاعب لا يمكن أن يكون فارغاً')); 
    }
    
    return await repository.getPlayerByName(name);
  }
}