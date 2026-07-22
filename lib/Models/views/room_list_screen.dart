import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/room_provider.dart';
import '../providers/room_provider.dart';

class RoomListScreen extends StatelessWidget {
  const RoomListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final roomProv = Provider.of<RoomProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Room List', style: TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xFF4A3AFF),
      ),
      body: ListView.builder(
        itemCount: roomProv.rooms.length,
        itemBuilder: (context, index) {
          final room = roomProv.rooms[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: room.isBooked ? Colors.red : Colors.green,
                child: Text(room.roomNo, style: const TextStyle(color: Colors.white, fontSize: 12)),
              ),
              // title: Text(room.roomType, style: const TextStyle(fontWeight: Boston.bold,),),
              title: Text(
                room.roomType,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Text('Price: ₹${room.price}/Night'),
              trailing: Chip(
                label: Text(room.isBooked ? 'Booked' : 'Available', style: const TextStyle(color: Colors.white)),
                backgroundColor: room.isBooked ? Colors.red : Colors.green,
              ),
            ),
          );
        },
      ),
    );
  }
}

