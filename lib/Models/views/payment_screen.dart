import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// Package imports use karne se 'Undefined class' wale saare errors theek ho jayenge
import 'package:hotel_management/models/booking_model.dart';
import 'package:hotel_management/models/room_model.dart';
import 'package:hotel_management/models/customer_model.dart';
import 'package:hotel_management/providers/booking_provider.dart';
import 'package:hotel_management/providers/room_provider.dart';

class PaymentScreen extends StatefulWidget {
  final CustomerModel customer;
  final RoomModel room;
  final int stayDays;
  final double totalAmount;

  const PaymentScreen({
    super.key,
    required this.customer,
    required this.room,
    required this.stayDays,
    required this.totalAmount,
  });

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  String selectedMethod = 'Cash';

  void _processPayment() {
    final bookingProv = Provider.of<BookingProvider>(context, listen: false);
    final roomProv = Provider.of<RoomProvider>(context, listen: false);

    // Create New Booking
    final newBooking = BookingModel(
      id: DateTime.now().toString(),
      room: widget.room,
      customer: widget.customer,
      checkIn: DateTime.now(),
      checkOut: DateTime.now().add(Duration(days: widget.stayDays)),
      totalAmount: widget.totalAmount,
      paymentMethod: selectedMethod,
      status: 'Confirmed',
    );

    bookingProv.addBooking(newBooking);
    roomProv.toggleRoomStatus(widget.room.id, true); // Mark room as booked

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        title: const Text('Success 🎉'),
        content: const Text('Room booked and Payment completed successfully!'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(ctx); // Close dialog
              Navigator.popUntil(context, (route) => route.isFirst); // Go to Dashboard
            },
            child: const Text('OK'),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Payment', style: TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xFF4A3AFF),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    Text('Customer: ${widget.customer.name}', style: const TextStyle(fontSize: 16)),
                    Text('Room: ${widget.room.roomType} (${widget.room.roomNo})', style: const TextStyle(fontSize: 16)),
                    Text('Stay duration: ${widget.stayDays} Days', style: const TextStyle(fontSize: 16)),
                    const Divider(),
                    Text('Total Payable: ₹${widget.totalAmount}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.green)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text('Choose Payment Method', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),

            // Standard Radio Buttons without extra package requirements
            RadioListTile<String>(
              title: const Text('Cash'),
              value: 'Cash',
              groupValue: selectedMethod,
              onChanged: (v) => setState(() => selectedMethod = v!),
            ),
            RadioListTile<String>(
              title: const Text('Credit/Debit Card'),
              value: 'Card',
              groupValue: selectedMethod,
              onChanged: (v) => setState(() => selectedMethod = v!),
            ),
            RadioListTile<String>(
              title: const Text('UPI / Net Banking'),
              value: 'UPI',
              groupValue: selectedMethod,
              onChanged: (v) => setState(() => selectedMethod = v!),
            ),
            const Spacer(),
            ElevatedButton(
              onPressed: _processPayment,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: Text('PAY ₹${widget.totalAmount}', style: const TextStyle(color: Colors.white, fontSize: 16)),
            )
          ],
        ),
      ),
    );
  }
}