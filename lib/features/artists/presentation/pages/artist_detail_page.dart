import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/router/routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_fonts.dart';
import '../../../../core/utils/date_formatter.dart';
import '../../../../injection_container.dart';
import '../cubit/artist_detail_cubit.dart';

class ArtistDetailPage extends StatelessWidget {
  final String artistId;
  const ArtistDetailPage({super.key, required this.artistId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<ArtistDetailCubit>()..loadArtist(artistId),
      child: Scaffold(
        body: BlocBuilder<ArtistDetailCubit, ArtistDetailState>(
          builder: (context, state) {
            if (state is ArtistDetailLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state is ArtistDetailError) {
              return Center(child: Text(state.message));
            }
            if (state is ArtistDetailLoaded) {
              final artist = state.artist;
              return CustomScrollView(
                slivers: [
                  SliverAppBar(
                    expandedHeight: 260,
                    pinned: true,
                    flexibleSpace: FlexibleSpaceBar(
                      background: CachedNetworkImage(
                        imageUrl: artist.avatarUrl ?? '',
                        fit: BoxFit.cover,
                        errorWidget: (_, __, ___) => Container(
                          color: AppColors.primaryLight.withValues(alpha: 0.3),
                          child: const Icon(Icons.person, size: 80, color: AppColors.primary),
                        ),
                      ),
                    ),
                  ),
                  SliverPadding(
                    padding: const EdgeInsets.all(20),
                    sliver: SliverList(
                      delegate: SliverChildListDelegate([
                        Row(
                          children: [
                            Expanded(
                              child: Text(artist.name,
                                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                        fontWeight: FontWeight.w700,
                                      )),
                            ),
                            Row(
                              children: [
                                const Icon(Icons.star, color: Colors.amber, size: 18),
                                const SizedBox(width: 4),
                                Text(artist.rating.toStringAsFixed(1),
                                    style: AppFonts.aBeeZee(fontWeight: FontWeight.w600)),
                                Text(' (${artist.reviewCount})',
                                    style: AppFonts.aBeeZee(color: AppColors.textSecondary)),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Row(
                          children: [
                            const Icon(Icons.location_on_outlined, size: 16, color: AppColors.textSecondary),
                            const SizedBox(width: 4),
                            Text(artist.city,
                                style: AppFonts.aBeeZee(color: AppColors.textSecondary)),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 8,
                          runSpacing: 6,
                          children: artist.specialties
                              .map((s) => Chip(label: Text(s)))
                              .toList(),
                        ),
                        const SizedBox(height: 16),
                        Text('About', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
                        const SizedBox(height: 8),
                        Text(artist.bio, style: AppFonts.aBeeZee(color: AppColors.textSecondary, height: 1.6)),
                        const SizedBox(height: 20),
                        if (artist.portfolio.isNotEmpty) ...[
                          Text('Portfolio', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
                          const SizedBox(height: 12),
                          SizedBox(
                            height: 120,
                            child: ListView.separated(
                              scrollDirection: Axis.horizontal,
                              itemCount: artist.portfolio.length,
                              separatorBuilder: (_, __) => const SizedBox(width: 10),
                              itemBuilder: (_, i) => ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: CachedNetworkImage(
                                  imageUrl: artist.portfolio[i].imageUrl,
                                  width: 120,
                                  height: 120,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                          ),
                        ],
                        const SizedBox(height: 100),
                      ]),
                    ),
                  ),
                ],
              );
            }
            return const SizedBox();
          },
        ),
        bottomNavigationBar: BlocBuilder<ArtistDetailCubit, ArtistDetailState>(
          builder: (context, state) {
            if (state is! ArtistDetailLoaded) return const SizedBox();
            final artist = state.artist;
            return Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.06),
                    blurRadius: 10,
                    offset: const Offset(0, -4),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Starting from',
                          style: AppFonts.aBeeZee(color: AppColors.textSecondary, fontSize: 12)),
                      Text(
                        DateFormatter.currency(artist.priceFrom),
                        style: AppFonts.aBeeZee(
                            fontWeight: FontWeight.w700,
                            fontSize: 18,
                            color: AppColors.primary),
                      ),
                    ],
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: artist.isAvailable
                          ? () => context.push(
                                Routes.selectSlot,
                                extra: {
                                  'providerId': artist.id,
                                  'providerType': 'artist',
                                },
                              )
                          : null,
                      child: Text(artist.isAvailable ? 'Book Now' : 'Unavailable'),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
