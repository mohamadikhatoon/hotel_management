
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// Sahi package imports lagayein
import 'package:hotel_management/models/room_model.dart';
import 'package:hotel_management/models/customer_model.dart';
import 'package:hotel_management/providers/room_provider.dart';
import 'package:hotel_management/providers/customer_provider.dart';

// YAHAN DEKHIYE: PaymentScreen ka import sahi package path ke sath add kar diya hai
import 'package:hotel_management/models/views/payment_screen.dart';

class BookingScreen extends StatefulWidget {
  const BookingScreen({super.key});

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  CustomerModel? selectedCustomer;
  RoomModel? selectedRoom;
  int stayDays = 1;

  @override
  Widget build(BuildContext context) {
    final roomProv = Provider.of<RoomProvider>(context);
    final custProv = Provider.of<CustomerProvider>(context);

    double totalAmount = selectedRoom != null ? selectedRoom!.price * stayDays : 0.0;

    return Scaffold(
      appBar: AppBar(
        title: const Text('New Booking', style: TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xFF4A3AFF),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Customer Dropdown
            DropdownButtonFormField<CustomerModel>(
              decoration: const InputDecoration(labelText: 'Select Customer', border: OutlineInputBorder()),
              items: custProv.customers.map((c) {
                return DropdownMenuItem(value: c, child: Text(c.name));
              }).toList(),
              onChanged: (val) => setState(() => selectedCustomer = val),
            ),
            const SizedBox(height: 16),

            // Room Dropdown
            DropdownButtonFormField<RoomModel>(
              decoration: const InputDecoration(labelText: 'Select Available Room', border: OutlineInputBorder()),
              items: roomProv.availableRooms.map((r) {
                return DropdownMenuItem(value: r, child: Text('${r.roomType} (Room ${r.roomNo})'));
              }).toList(),
              onChanged: (val) => setState(() => selectedRoom = val),
            ),
            const SizedBox(height: 16),

            // Stay Duration
            Row(
              children: [
                const Text('Stay Duration:', style: TextStyle(fontSize: 16)),
                const Spacer(),
                IconButton(
                  icon: const Icon(Icons.remove),
                  onPressed: stayDays > 1 ? () => setState(() => stayDays--) : null,
                ),
                Text('$stayDays Days', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                IconButton(
                  icon: const Icon(Icons.add),
                  onPressed: () => setState(() => stayDays++),
                ),
              ],
            ),
            const Divider(),
            const SizedBox(height: 10),
            Text(
              'Total Amount: ₹$totalAmount',
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.green),
              textAlign: TextAlign.center,
            ),
            const Spacer(),
            ElevatedButton(
              onPressed: (selectedCustomer != null && selectedRoom != null)
                  ? () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    // Yahan PaymentScreen ko sahi data ke sath pass kar diya hai
                    builder: (context) => PaymentScreen(
                      customer: selectedCustomer!,
                      room: selectedRoom!,
                      stayDays: stayDays,
                      totalAmount: totalAmount,
                    ),
                  ),
                );
              }
                  : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF4A3AFF),
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: const Text('CONTINUE TO PAYMENT', style: TextStyle(color: Colors.white, fontSize: 16)),
            )
          ],
        ),
      ),
    );
  }
}