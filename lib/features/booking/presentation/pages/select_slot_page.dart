import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../../../core/router/routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_fonts.dart';
import '../../../../injection_container.dart';
import '../../domain/entities/booking.dart';
import '../cubit/booking_cubit.dart';

class SelectSlotPage extends StatefulWidget {
  final String providerId;
  final String providerType;

  const SelectSlotPage({
    super.key,
    required this.providerId,
    required this.providerType,
  });

  @override
  State<SelectSlotPage> createState() => _SelectSlotPageState();
}

class _SelectSlotPageState extends State<SelectSlotPage> {
  DateTime _selectedDate = DateTime.now();
  TimeSlot? _selectedSlot;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<BookingCubit>()
        ..loadAvailableSlots(widget.providerId, _selectedDate),
      child: Scaffold(
        appBar: AppBar(title: const Text('Select a Slot')),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _DatePicker(
              selectedDate: _selectedDate,
              onDateChanged: (date) {
                setState(() {
                  _selectedDate = date;
                  _selectedSlot = null;
                });
              },
            ),
            const Divider(),
            Expanded(
              child: BlocBuilder<BookingCubit, BookingState>(
                builder: (context, state) {
                  if (state is BookingSlotsLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (state is BookingError) {
                    return Center(child: Text(state.message));
                  }
                  if (state is BookingSlotsLoaded) {
                    if (state.slots.isEmpty) {
                      return const Center(
                          child: Text('No slots available for this date'));
                    }
                    return GridView.builder(
                      padding: const EdgeInsets.all(16),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        childAspectRatio: 2.2,
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 10,
                      ),
                      itemCount: state.slots.length,
                      itemBuilder: (_, i) {
                        final slot = state.slots[i];
                        final isSelected = _selectedSlot?.id == slot.id;
                        return GestureDetector(
                          onTap: slot.isAvailable
                              ? () => setState(() => _selectedSlot = slot)
                              : null,
                          child: Container(
                            decoration: BoxDecoration(
                              color: !slot.isAvailable
                                  ? Colors.grey.shade100
                                  : isSelected
                                      ? AppColors.primary
                                      : Colors.white,
                              border: Border.all(
                                color: isSelected
                                    ? AppColors.primary
                                    : AppColors.cardBorder,
                              ),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Center(
                              child: Text(
                                DateFormat('HH:mm').format(slot.startTime),
                                style: AppFonts.aBeeZee(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 13,
                                  color: !slot.isAvailable
                                      ? Colors.grey
                                      : isSelected
                                          ? Colors.white
                                          : AppColors.textPrimary,
                                ),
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
          ],
        ),
        bottomNavigationBar: Padding(
          padding: const EdgeInsets.all(20),
          child: ElevatedButton(
            onPressed: _selectedSlot == null
                ? null
                : () => context.push(
                      Routes.bookingConfirm,
                      extra: {
                        'providerId': widget.providerId,
                        'providerType': widget.providerType,
                        'slotId': _selectedSlot!.id,
                        'scheduledAt': _selectedSlot!.startTime.toIso8601String(),
                      },
                    ),
            child: const Text('Continue'),
          ),
        ),
      ),
    );
  }
}

class _DatePicker extends StatelessWidget {
  final DateTime selectedDate;
  final ValueChanged<DateTime> onDateChanged;

  const _DatePicker({
    required this.selectedDate,
    required this.onDateChanged,
  });

  @override
  Widget build(BuildContext context) {
    final dates = List.generate(
      14,
      (i) => DateTime.now().add(Duration(days: i)),
    );

    return SizedBox(
      height: 90,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        itemCount: dates.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (_, i) {
          final date = dates[i];
          final isSelected = DateFormat('yyyyMMdd').format(date) ==
              DateFormat('yyyyMMdd').format(selectedDate);
          return GestureDetector(
            onTap: () => onDateChanged(date),
            child: Container(
              width: 52,
              decoration: BoxDecoration(
                color: isSelected ? AppColors.primary : Colors.white,
                border: Border.all(
                  color:
                      isSelected ? AppColors.primary : AppColors.cardBorder,
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    DateFormat('EEE').format(date),
                    style: AppFonts.aBeeZee(
                      fontSize: 11,
                      color: isSelected ? Colors.white70 : AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    date.day.toString(),
                    style: AppFonts.aBeeZee(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: isSelected ? Colors.white : AppColors.textPrimary,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
