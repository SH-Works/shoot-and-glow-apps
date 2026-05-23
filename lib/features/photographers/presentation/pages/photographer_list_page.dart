import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/router/routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_fonts.dart';
import '../../../../core/utils/date_formatter.dart';
import '../../../../injection_container.dart';
import '../cubit/photographer_list_cubit.dart';

class PhotographerListPage extends StatelessWidget {
  const PhotographerListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<PhotographerListCubit>()..loadPhotographers(),
      child: Scaffold(
        appBar: AppBar(title: const Text('Photographers')),
        body: BlocBuilder<PhotographerListCubit, PhotographerListState>(
          builder: (context, state) {
            if (state is PhotographerListLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state is PhotographerListError) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(state.message),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: () =>
                          context.read<PhotographerListCubit>().loadPhotographers(),
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              );
            }
            if (state is PhotographerListLoaded) {
              if (state.photographers.isEmpty) {
                return const Center(child: Text('No photographers found'));
              }
              return ListView.separated(
                padding: const EdgeInsets.all(16),
                itemCount: state.photographers.length,
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemBuilder: (_, i) {
                  final p = state.photographers[i];
                  return GestureDetector(
                    onTap: () =>
                        context.push('${Routes.photographers}/${p.id}'),
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Row(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: CachedNetworkImage(
                                imageUrl: p.avatarUrl ?? '',
                                width: 80,
                                height: 80,
                                fit: BoxFit.cover,
                                errorWidget: (_, __, ___) => Container(
                                  width: 80,
                                  height: 80,
                                  color: AppColors.secondaryLight.withValues(alpha: 0.2),
                                  child: const Icon(Icons.camera_alt, color: AppColors.secondary),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(p.name,
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleSmall
                                          ?.copyWith(fontWeight: FontWeight.w600)),
                                  const SizedBox(height: 4),
                                  Text(p.city,
                                      style: AppFonts.aBeeZee(
                                          color: AppColors.textSecondary, fontSize: 12)),
                                  const SizedBox(height: 4),
                                  Wrap(
                                    spacing: 4,
                                    children: p.genres
                                        .take(2)
                                        .map((g) => Chip(
                                              label: Text(g,
                                                  style: AppFonts.aBeeZee(fontSize: 10)),
                                              padding: EdgeInsets.zero,
                                              materialTapTargetSize:
                                                  MaterialTapTargetSize.shrinkWrap,
                                            ))
                                        .toList(),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    'From ${DateFormatter.currency(p.priceFrom)}',
                                    style: AppFonts.aBeeZee(
                                        color: AppColors.primary,
                                        fontWeight: FontWeight.w600,
                                        fontSize: 13),
                                  ),
                                ],
                              ),
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.star, color: Colors.amber, size: 14),
                                Text(p.rating.toStringAsFixed(1),
                                    style: AppFonts.aBeeZee(
                                        fontWeight: FontWeight.w600, fontSize: 13)),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              );
            }
            return const SizedBox();
          },
        ),
      ),
    );
  }
}
