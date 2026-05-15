import 'package:dartz/dartz.dart';
import '../../../../core/errors/failure.dart';
import '../../domain/entities/anime.dart';
import '../../domain/repositories/anime_repository.dart';
import '../datasources/anime_remote_data_source.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'anime_repository_impl.g.dart';

class AnimeRepositoryImpl implements AnimeRepository {
  final AnimeRemoteDataSource remoteDataSource;

  AnimeRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, List<Anime>>> getPopularAnimes() async {
    try {
      final models = await remoteDataSource.getPopularAnimes();
      // Converte a lista de Models para Entidades
      final entities = models.map((model) => model.toEntity()).toList();
      return Right(entities);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}

@riverpod
AnimeRepository animeRepository(AnimeRepositoryRef ref) {
  final dataSource = ref.watch(animeRemoteDataSourceProvider);
  return AnimeRepositoryImpl(dataSource);
}
