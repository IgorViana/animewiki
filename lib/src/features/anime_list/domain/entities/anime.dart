import 'package:freezed_annotation/freezed_annotation.dart';

part 'anime.freezed.dart';

@freezed
class Anime with _$Anime {
  const factory Anime({
    required int id,
    required String title,
    String? imageUrl,
    String? type,
    String? episodes,
  }) = _Anime;
}
