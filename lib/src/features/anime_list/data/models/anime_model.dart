import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:xml/xml.dart';
import '../../domain/entities/anime.dart';

part 'anime_model.freezed.dart';

@freezed
class AnimeModel with _$AnimeModel {
  const factory AnimeModel({
    required int id,
    required String title,
    String? imageUrl,
    String? type,
    String? episodes,
  }) = _AnimeModel;

  const AnimeModel._();

  // Converte XML do AniDB para o nosso Model
  factory AnimeModel.fromXml(XmlElement element) {
    return AnimeModel(
      id: int.parse(element.getAttribute('id') ?? '0'),
      title: element.findElements('title').firstWhere(
        (e) => e.getAttribute('xml:lang') == 'en' || e.getAttribute('type') == 'main',
        orElse: () => element.findElements('title').first,
      ).innerText,
      imageUrl: 'https://cdn.anidb.net/images/main/${element.findElements('picture').firstOrNull?.innerText ?? ''}',
      type: element.findElements('type').firstOrNull?.innerText,
      episodes: element.findElements('episodecount').firstOrNull?.innerText,
    );
  }

  // Converte o Model (Data) para a Entidade (Domain)
  // Isso mantém as camadas separadas.
  Anime toEntity() {
    return Anime(
      id: id,
      title: title,
      imageUrl: imageUrl,
      type: type,
      episodes: episodes,
    );
  }
}
