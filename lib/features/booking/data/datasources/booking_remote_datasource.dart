import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/constants/api_constants.dart';
import '../../../../core/errors/exceptions.dart';
import '../models/booking_model.dart';

abstract class BookingRemoteDataSource {
  Future<List<TimeSlotModel>> getAvailableSlots(String providerId, DateTime date);
  Future<BookingModel> createBooking(Map<String, dynamic> data);
  Future<List<BookingModel>> getMyBookings();
  Future<BookingModel> getBookingById(String id);
  Future<void> cancelBooking(String id);
}

@Singleton(as: BookingRemoteDataSource)
class BookingRemoteDataSourceImpl implements BookingRemoteDataSource {
  final Dio _dio;
  BookingRemoteDataSourceImpl(this._dio);

  @override
  Future<List<TimeSlotModel>> getAvailableSlots(
    String providerId,
    DateTime date,
  ) async {
    try {
      final response = await _dio.get(
        ApiConstants.availableSlots(providerId),
        queryParameters: {'date': date.toIso8601String().substring(0, 10)},
      );
      final data = response.data['data'] as List;
      return data
          .map((e) => TimeSlotModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      _handleError(e);
    }
  }

  @override
  Future<BookingModel> createBooking(Map<String, dynamic> data) async {
    try {
      final response = await _dio.post(ApiConstants.bookings, data: data);
      return BookingModel.fromJson(
          response.data['data'] as Map<String, dynamic>);
    } on DioException catch (e) {
      _handleError(e);
    }
  }

  @override
  Future<List<BookingModel>> getMyBookings() async {
    try {
      final response = await _dio.get(ApiConstants.bookings);
      final data = response.data['data'] as List;
      return data
          .map((e) => BookingModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      _handleError(e);
    }
  }

  @override
  Future<BookingModel> getBookingById(String id) async {
    try {
      final response = await _dio.get(ApiConstants.bookingById(id));
      return BookingModel.fromJson(
          response.data['data'] as Map<String, dynamic>);
    } on DioException catch (e) {
      _handleError(e);
    }
  }

  @override
  Future<void> cancelBooking(String id) async {
    try {
      await _dio.delete(ApiConstants.bookingById(id));
    } on DioException catch (e) {
      _handleError(e);
    }
  }

  Never _handleError(DioException e) {
    if (e.type == DioExceptionType.connectionError ||
        e.type == DioExceptionType.connectionTimeout) {
      throw const NetworkException();
    }
    if (e.response?.statusCode == 401) throw const UnauthorizedException();
    final message = e.response?.data?['message'] as String? ?? 'Server error';
    throw ServerException(message: message, statusCode: e.response?.statusCode);
  }
}
