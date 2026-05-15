import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/entities/anime.dart';
import '../../data/repositories/anime_repository_impl.dart';

part 'anime_list_provider.g.dart';

@riverpod
class AnimeList extends _$AnimeList {
  @override
  FutureOr<List<Anime>> build() async {
    // Buscamos o repositório através do provider que já criamos
    final repository = ref.watch(animeRepositoryProvider);
    
    // Chamamos a função e tratamos o resultado (Either)
    final result = await repository.getPopularAnimes();
    
    return result.fold(
      (failure) => throw failure.message,
      (animes) => animes,
    );
  }
}
