import 'room_model.dart';
import 'customer_model.dart';

class BookingModel {
  final String id;
  final RoomModel room;
  final CustomerModel customer;
  final DateTime checkIn;
  final DateTime checkOut;
  final double totalAmount;
  final String paymentMethod;
  final String status; // 'Confirmed' ya 'Pending'

  BookingModel({
    required this.id,
    required this.room,
    required this.customer,
    required this.checkIn,
    required this.checkOut,
    required this.totalAmount,
    required this.paymentMethod,
    required this.status,
  });
}