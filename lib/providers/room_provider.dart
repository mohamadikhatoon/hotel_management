import 'package:flutter/material.dart';
import '../models/room_model.dart';

class RoomProvider with ChangeNotifier {
  final List<RoomModel> _rooms = [
    RoomModel(id: '1', roomNo: '101', roomType: 'Deluxe Room', price: 2000),
    RoomModel(id: '2', roomNo: '102', roomType: 'Super Deluxe Room', price: 3500),
    RoomModel(id: '3', roomNo: '103', roomType: 'Suite Room', price: 5000),
    RoomModel(id: '4', roomNo: '104', roomType: 'Family Room', price: 3000),
    RoomModel(id: '5', roomNo: '105', roomType: 'Luxury Room', price: 7000),
  ];

  List<RoomModel> get rooms => _rooms;
  List<RoomModel> get availableRooms => _rooms.where((r) => !r.isBooked).toList();
  List<RoomModel> get bookedRooms => _rooms.where((r) => r.isBooked).toList();

  void toggleRoomStatus(String roomId, bool status) {
    final index = _rooms.indexWhere((r) => r.id == roomId);
    if (index != -1) {
      _rooms[index].isBooked = status;
      notifyListeners();
    }
  }
}