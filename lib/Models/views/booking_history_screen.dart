import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// Sahi package imports lagayein
import 'package:hotel_management/providers/booking_provider.dart';
class BookingHistoryScreen extends StatelessWidget {
  const BookingHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final bookingProv = Provider.of<BookingProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Booking History', style: TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xFF4A3AFF),
      ),
      body: bookingProv.bookings.isEmpty
          ? const Center(child: Text('No Booking history found.'))
          : ListView.builder(
        itemCount: bookingProv.bookings.length,
        itemBuilder: (context, index) {
          final booking = bookingProv.bookings[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListTile(
              title: Text('${booking.customer.name} - Room ${booking.room.roomNo}'),
              subtitle: Text('Status: ${booking.status} | Pay Method: ${booking.paymentMethod}'),
              trailing: Text('₹${booking.totalAmount}', style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.green)),
            ),
          );
        },
      ),
    );
  }
}