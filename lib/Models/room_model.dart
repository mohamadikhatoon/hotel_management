class RoomModel {
  final String id;
  final String roomNo;
  final String roomType;
  final double price;
  bool isBooked;

  RoomModel({
    required this.id,
    required this.roomNo,
    required this.roomType,
    required this.price,
    this.isBooked = false,
  });
}