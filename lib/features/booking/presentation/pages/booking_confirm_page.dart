import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/router/routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_fonts.dart';
import '../../../../core/utils/date_formatter.dart';
import '../../../../injection_container.dart';
import '../cubit/booking_cubit.dart';

class BookingConfirmPage extends StatefulWidget {
  final Map<String, dynamic> booking;

  const BookingConfirmPage({super.key, required this.booking});

  @override
  State<BookingConfirmPage> createState() => _BookingConfirmPageState();
}

class _BookingConfirmPageState extends State<BookingConfirmPage> {
  final _notesController = TextEditingController();

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheduledAt = DateTime.parse(widget.booking['scheduledAt'] as String);

    return BlocProvider(
      create: (_) => sl<BookingCubit>(),
      child: Scaffold(
        appBar: AppBar(title: const Text('Confirm Booking')),
        body: BlocConsumer<BookingCubit, BookingState>(
          listener: (context, state) {
            if (state is BookingCreated) {
              context.go(Routes.bookingSuccess);
            } else if (state is BookingError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: AppColors.error,
                ),
              );
            }
          },
          builder: (context, state) {
            return SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _SummaryCard(
                    label: 'Date & Time',
                    value: DateFormatter.dateTime(scheduledAt),
                    icon: Icons.calendar_today_outlined,
                  ),
                  const SizedBox(height: 12),
                  _SummaryCard(
                    label: 'Service Type',
                    value: (widget.booking['providerType'] as String)
                        .toUpperCase(),
                    icon: Icons.category_outlined,
                  ),
                  const SizedBox(height: 24),
                  Text('Additional Notes',
                      style: Theme.of(context)
                          .textTheme
                          .titleMedium
                          ?.copyWith(fontWeight: FontWeight.w600)),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _notesController,
                    maxLines: 4,
                    decoration: const InputDecoration(
                      hintText:
                          'Any special requests or details for your artist…',
                    ),
                  ),
                  const SizedBox(height: 32),
                  ElevatedButton(
                    onPressed: state is BookingCreating
                        ? null
                        : () {
                            context.read<BookingCubit>().createBooking(
                                  providerId:
                                      widget.booking['providerId'] as String,
                                  providerType:
                                      widget.booking['providerType'] as String,
                                  slotId: widget.booking['slotId'] as String,
                                  scheduledAt: scheduledAt,
                                  notes: _notesController.text.trim().isEmpty
                                      ? null
                                      : _notesController.text.trim(),
                                );
                          },
                    child: state is BookingCreating
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                                strokeWidth: 2, color: Colors.white),
                          )
                        : const Text('Confirm Booking'),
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

class _SummaryCard extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;

  const _SummaryCard({
    required this.label,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColors.cardBorder),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, color: AppColors.primary, size: 22),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label,
                  style: AppFonts.aBeeZee(
                      color: AppColors.textSecondary, fontSize: 12)),
              const SizedBox(height: 2),
              Text(value,
                  style: AppFonts.aBeeZee(
                      fontWeight: FontWeight.w600, fontSize: 15)),
            ],
          ),
        ],
      ),
    );
  }
}
