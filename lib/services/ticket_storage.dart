class TicketStorage {
  static final List<Map<String, dynamic>> _tickets = [];

  static void addTicket(Map<String, dynamic> ticket) {
    _tickets.add(ticket);
  }

  static List<Map<String, dynamic>> getTickets() {
    return List.from(_tickets);
  }

  static void clearTickets() {
    _tickets.clear();
  }
}