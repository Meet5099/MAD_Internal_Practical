class Ticket {
  final int? id;
  final String ticketNumber;
  final int userId;
  final int placeId;
  final String placeName;
  final DateTime visitDate;
  final double price;

  Ticket({
    this.id,
    required this.ticketNumber,
    required this.userId,
    required this.placeId,
    required this.placeName,
    required this.visitDate,
    required this.price,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'ticketNumber': ticketNumber,
      'userId': userId,
      'placeId': placeId,
      'placeName': placeName,
      'visitDate': visitDate.toIso8601String(),
      'price': price,
    };
  }

  factory Ticket.fromMap(Map<String, dynamic> map) {
    return Ticket(
      id: map['id'],
      ticketNumber: map['ticketNumber'],
      userId: map['userId'],
      placeId: map['placeId'],
      placeName: map['placeName'],
      visitDate: DateTime.parse(map['visitDate']),
      price: map['price'],
    );
  }
}