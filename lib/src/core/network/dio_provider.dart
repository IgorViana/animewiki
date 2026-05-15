import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'dio_provider.g.dart';

@riverpod
Dio dio(DioRef ref) {
  final dio = Dio(
    BaseOptions(
      baseUrl: 'http://api.anidb.net:9001/httpapi',
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      queryParameters: {
        'client': 'animepedia_app', // Nome do seu cliente (deve ser registrado no AniDB se for publicar)
        'clientver': '1',
        'protover': '1',
      },
    ),
  );

  // Adicionando um logger simples para debug
  dio.interceptors.add(LogInterceptor(
    requestBody: true,
    responseBody: true,
  ));

  return dio;
}
