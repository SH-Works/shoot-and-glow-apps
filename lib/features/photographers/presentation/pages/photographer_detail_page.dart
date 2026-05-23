import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/router/routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_fonts.dart';
import '../../../../core/utils/date_formatter.dart';
import '../../../../injection_container.dart';
import '../cubit/photographer_detail_cubit.dart';

class PhotographerDetailPage extends StatelessWidget {
  final String photographerId;
  const PhotographerDetailPage({super.key, required this.photographerId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          sl<PhotographerDetailCubit>()..loadPhotographer(photographerId),
      child: Scaffold(
        body: BlocBuilder<PhotographerDetailCubit, PhotographerDetailState>(
          builder: (context, state) {
            if (state is PhotographerDetailLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state is PhotographerDetailError) {
              return Center(child: Text(state.message));
            }
            if (state is PhotographerDetailLoaded) {
              final p = state.photographer;
              return CustomScrollView(
                slivers: [
                  SliverAppBar(
                    expandedHeight: 260,
                    pinned: true,
                    flexibleSpace: FlexibleSpaceBar(
                      background: CachedNetworkImage(
                        imageUrl: p.avatarUrl ?? '',
                        fit: BoxFit.cover,
                        errorWidget: (_, __, ___) => Container(
                          color: AppColors.secondaryLight.withValues(alpha: 0.2),
                          child: const Icon(Icons.camera_alt,
                              size: 80, color: AppColors.secondary),
                        ),
                      ),
                    ),
                  ),
                  SliverPadding(
                    padding: const EdgeInsets.all(20),
                    sliver: SliverList(
                      delegate: SliverChildListDelegate([
                        Text(p.name,
                            style: Theme.of(context)
                                .textTheme
                                .headlineSmall
                                ?.copyWith(fontWeight: FontWeight.w700)),
                        const SizedBox(height: 6),
                        Row(
                          children: [
                            const Icon(Icons.location_on_outlined,
                                size: 16, color: AppColors.textSecondary),
                            const SizedBox(width: 4),
                            Text(p.city,
                                style: AppFonts.aBeeZee(
                                    color: AppColors.textSecondary)),
                            const Spacer(),
                            const Icon(Icons.star,
                                color: Colors.amber, size: 16),
                            const SizedBox(width: 4),
                            Text('${p.rating.toStringAsFixed(1)} (${p.reviewCount})',
                                style: AppFonts.aBeeZee(
                                    fontWeight: FontWeight.w600)),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 8,
                          runSpacing: 6,
                          children:
                              p.genres.map((g) => Chip(label: Text(g))).toList(),
                        ),
                        const SizedBox(height: 16),
                        Text('About',
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(fontWeight: FontWeight.w600)),
                        const SizedBox(height: 8),
                        Text(p.bio,
                            style: AppFonts.aBeeZee(
                                color: AppColors.textSecondary, height: 1.6)),
                        if (p.equipment.isNotEmpty) ...[
                          const SizedBox(height: 16),
                          Text('Equipment',
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(fontWeight: FontWeight.w600)),
                          const SizedBox(height: 8),
                          Wrap(
                            spacing: 8,
                            runSpacing: 6,
                            children: p.equipment
                                .map((e) => Chip(label: Text(e)))
                                .toList(),
                          ),
                        ],
                        if (p.portfolio.isNotEmpty) ...[
                          const SizedBox(height: 20),
                          Text('Portfolio',
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(fontWeight: FontWeight.w600)),
                          const SizedBox(height: 12),
                          SizedBox(
                            height: 140,
                            child: ListView.separated(
                              scrollDirection: Axis.horizontal,
                              itemCount: p.portfolio.length,
                              separatorBuilder: (_, __) =>
                                  const SizedBox(width: 10),
                              itemBuilder: (_, i) => ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: CachedNetworkImage(
                                  imageUrl: p.portfolio[i].imageUrl,
                                  width: 140,
                                  height: 140,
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
        bottomNavigationBar:
            BlocBuilder<PhotographerDetailCubit, PhotographerDetailState>(
          builder: (context, state) {
            if (state is! PhotographerDetailLoaded) return const SizedBox();
            final p = state.photographer;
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
                          style: AppFonts.aBeeZee(
                              color: AppColors.textSecondary, fontSize: 12)),
                      Text(
                        DateFormatter.currency(p.priceFrom),
                        style: AppFonts.aBeeZee(
                            fontWeight: FontWeight.w700,
                            fontSize: 18,
                            color: AppColors.secondary),
                      ),
                    ],
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: p.isAvailable
                          ? () => context.push(
                                Routes.selectSlot,
                                extra: {
                                  'providerId': p.id,
                                  'providerType': 'photographer',
                                },
                              )
                          : null,
                      child: Text(
                          p.isAvailable ? 'Book Now' : 'Unavailable'),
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
