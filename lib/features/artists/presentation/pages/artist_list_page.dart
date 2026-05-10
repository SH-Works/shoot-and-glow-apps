import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/router/routes.dart';
import '../../../../injection_container.dart';
import '../cubit/artist_list_cubit.dart';
import '../widgets/artist_card.dart';

class ArtistListPage extends StatefulWidget {
  const ArtistListPage({super.key});

  @override
  State<ArtistListPage> createState() => _ArtistListPageState();
}

class _ArtistListPageState extends State<ArtistListPage> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<ArtistListCubit>()..loadArtists(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Makeup Artists'),
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(64),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
              child: BlocBuilder<ArtistListCubit, ArtistListState>(
                builder: (context, _) => TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    hintText: 'Search artists…',
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: _searchController.text.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear),
                            onPressed: () {
                              _searchController.clear();
                              context.read<ArtistListCubit>().loadArtists();
                            },
                          )
                        : null,
                  ),
                  onChanged: (v) =>
                      context.read<ArtistListCubit>().searchArtists(v),
                ),
              ),
            ),
          ),
        ),
        body: BlocBuilder<ArtistListCubit, ArtistListState>(
          builder: (context, state) {
            if (state is ArtistListLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state is ArtistListError) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(state.message),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: () =>
                          context.read<ArtistListCubit>().loadArtists(),
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              );
            }
            if (state is ArtistListLoaded) {
              if (state.artists.isEmpty) {
                return const Center(child: Text('No artists found'));
              }
              return ListView.separated(
                padding: const EdgeInsets.all(16),
                itemCount: state.artists.length,
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemBuilder: (_, i) => ArtistCard(
                  artist: state.artists[i],
                  onTap: () => context.push(
                    '${Routes.artists}/${state.artists[i].id}',
                  ),
                ),
              );
            }
            return const SizedBox();
          },
        ),
      ),
    );
  }
}
