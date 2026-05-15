import 'package:dartz/dartz.dart';
import '../../../../core/errors/failure.dart';
import '../entities/anime.dart';

abstract class AnimeRepository {
  Future<Either<Failure, List<Anime>>> getPopularAnimes();
}
