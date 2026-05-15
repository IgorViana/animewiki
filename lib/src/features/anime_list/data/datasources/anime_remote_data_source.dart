import 'package:dio/dio.dart';
import 'package:xml/xml.dart';
import '../../../../core/network/dio_provider.dart';
import '../models/anime_model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'anime_remote_data_source.g.dart';

abstract class AnimeRemoteDataSource {
  Future<List<AnimeModel>> getPopularAnimes();
}

class AnimeRemoteDataSourceImpl implements AnimeRemoteDataSource {
  final Dio _dio;

  AnimeRemoteDataSourceImpl(this._dio);

  @override
  Future<List<AnimeModel>> getPopularAnimes() async {
    // A API do AniDB para buscar múltiplos animes geralmente requer parâmetros específicos.
    // Como exemplo inicial, vamos usar a busca (search) ou o endpoint de 'hot' se disponível.
    // Nota: AniDB HTTP API é complexa. Vamos simular a estrutura base.
    
    try {
      final response = await _dio.get('', queryParameters: {
        'request': 'anime',
        // Outros parâmetros como 'aid' ou buscas seriam necessários
      });

      if (response.statusCode == 200) {
        final document = XmlDocument.parse(response.data.toString());
        final animeElements = document.findAllElements('anime');
        
        return animeElements.map((element) => AnimeModel.fromXml(element)).toList();
      } else {
        throw Exception('Erro ao buscar animes');
      }
    } catch (e) {
      rethrow;
    }
  }
}

@riverpod
AnimeRemoteDataSource animeRemoteDataSource(AnimeRemoteDataSourceRef ref) {
  final dio = ref.watch(dioProvider);
  return AnimeRemoteDataSourceImpl(dio);
}
