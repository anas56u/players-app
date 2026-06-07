import 'package:dartz/dartz.dart';
import 'package:players_app/core/errors/Failure.dart';
import 'package:players_app/features/player_search/data/datasources/player_remote_data_source.dart';
import 'package:players_app/features/player_search/domain/entities/player_entity.dart';
import 'package:players_app/features/player_search/domain/repositories/player_repository.dart';

class PlayerRepositoryImpl implements IPlayerRepository {
  final IPlayerRemoteDataSource remoteDataSource;

  PlayerRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, PlayerEntity>> getPlayerByName(String name) async {
    try {
      final remotePlayer = await remoteDataSource.getPlayerByName(name);
     
      return Right(remotePlayer);
      
    } on Exception  {
      return Left(ServerFailure('تعذر جلب بيانات اللاعب، تأكد من الاسم أو جرب لاحقاً.'));
    } catch (e) {
      return Left(ServerFailure('حدث خطأ غير متوقع.'));
    }
  }
}