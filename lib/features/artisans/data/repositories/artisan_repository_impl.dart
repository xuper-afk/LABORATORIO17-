import 'package:dartz/dartz.dart';
import 'package:artesanias_andinas_lab17/core/errors/failures.dart';

import '../../domain/entities/artisan_entity.dart';
import '../../domain/repositories/artisan_repository.dart';
import '../datasources/artisan_remote_data_source.dart';

class ArtisanRepositoryImpl implements ArtisanRepository {
  final ArtisanRemoteDataSource remoteDataSource;

  ArtisanRepositoryImpl({
    required this.remoteDataSource,
  });

  @override
  Future<Either<Failure, List<ArtisanEntity>>> getArtisans() async {
    try {
      final remoteArtisans = await remoteDataSource.getArtisans();

      return Right(
        remoteArtisans
            .map((model) => model.toEntity())
            .toList(),
      );
    } catch (e) {
      return Left(
        ServerFailure(
          message: e.toString(),
        ),
      );
    }
  }

  @override
  Future<Either<Failure, ArtisanEntity>> getArtisanById(int id) async {
    return const Left(
      ServerFailure(
        message: 'Método no implementado aún',
      ),
    );
  }

  @override
  Future<Either<Failure, void>> createArtisan(
    ArtisanEntity artisan,
  ) async {
    return const Left(
      ServerFailure(
        message: 'Método no implementado aún',
      ),
    );
  }
}