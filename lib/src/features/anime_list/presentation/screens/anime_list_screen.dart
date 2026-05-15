import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/anime_list_provider.dart';

class AnimeListScreen extends ConsumerWidget {
  const AnimeListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Escuta o estado do provider (loading, error, data)
    final animeListAsync = ref.watch(animeListProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Animepedia - Popular'),
        centerTitle: true,
      ),
      body: animeListAsync.when(
        data: (animes) => ListView.builder(
          itemCount: animes.length,
          itemBuilder: (context, index) {
            final anime = animes[index];
            return ListTile(
              leading: anime.imageUrl != null 
                ? Image.network(anime.imageUrl!, width: 50, errorBuilder: (_, __, ___) => const Icon(Icons.movie))
                : const Icon(Icons.movie),
              title: Text(anime.title),
              subtitle: Text('Episódios: ${anime.episodes ?? "N/A"}'),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                // Futura navegação para detalhes
              },
            );
          },
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, color: Colors.red, size: 60),
              const SizedBox(height: 16),
              Text('Erro: $error', textAlign: TextAlign.center),
              ElevatedButton(
                onPressed: () => ref.refresh(animeListProvider),
                child: const Text('Tentar novamente'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
