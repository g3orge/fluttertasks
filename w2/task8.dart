void main() {
  final Hotel hotel = Hotel();
  
  hotel.addRoom(StandardRoom(101, 50.0));
  hotel.addRoom(StandardRoom(102, 50.0));
  hotel.addRoom(DeluxeRoom(201, 100.0));
  hotel.addRoom(DeluxeRoom(202, 100.0));
  hotel.addRoom(SuiteRoom(301, 200.0));
  
  final BookingManager bookingManager = BookingManager(hotel);
  final StatisticsService statisticsService = StatisticsService(hotel, bookingManager);
  
  final Guest guest1 = Guest('Иван Иванов', 'ivan@example.com', '+375291234567');
  final Guest guest2 = Guest('Мария Петрова', 'maria@example.com', '+375297654321');
  
  final DateTime today = DateTime.now();
  final DateTime checkIn1 = DateTime(today.year, today.month, today.day + 1);
  final DateTime checkOut1 = DateTime(today.year, today.month, today.day + 3);
  final DateTime checkIn2 = DateTime(today.year, today.month, today.day + 5);
  final DateTime checkOut2 = DateTime(today.year, today.month, today.day + 7);
  
  final Booking? booking1 = bookingManager.createBooking(
    hotel.rooms[0],
    guest1,
    checkIn1,
    checkOut1,
  );
  
  if (booking1 != null) {
    final Payment payment1 = Payment(100.0, DateTime.now(), 'card');
    booking1.payment = payment1;
    print('Бронирование создано: комната ${booking1.room.number}');
  }
  
  final Booking? booking2 = bookingManager.createBooking(
    hotel.rooms[2],
    guest2,
    checkIn2,
    checkOut2,
  );
  
  if (booking2 != null) {
    final Payment payment2 = Payment(200.0, DateTime.now(), 'cash');
    booking2.payment = payment2;
    print('Бронирование создано: комната ${booking2.room.number}');
  }
  
  print('\nСтатистика:');
  print('Свободных комнат: ${statisticsService.getFreeRoomsCount()}');
  print('Бронирований за месяц: ${statisticsService.getBookingsCountForMonth(today.month, today.year)}');
  print('Бронирований за год: ${statisticsService.getBookingsCountForYear(today.year)}');
  print('\nИнофрмация о клиентах:');
  statisticsService.getGuestsInfo();
}

class Guest {
  final String name;
  final String email;
  final String phone;
  
  Guest(this.name, this.email, this.phone);
  
  @override
  String toString() => '$name ($email, $phone)';
}

abstract class Room {
  final int number;
  final double price;
  
  Room(this.number, this.price);
  
  String getRoomType();
  
  bool isAvailable(DateTime start, DateTime end, List<Booking> bookings) {
    for (final Booking booking in bookings) {
      if (booking.room.number == number && booking.isActive()) {
        if (start.isBefore(booking.checkOut) && end.isAfter(booking.checkIn)) {
          return false;
        }
      }
    }
    return true;
  }
  
  @override
  String toString() => 'Комната $number (${getRoomType()}) - \$$price/ночь';
}

class StandardRoom extends Room {
  StandardRoom(super.number, super.price);
  
  @override
  String getRoomType() => 'Стандарт';
}

class DeluxeRoom extends Room {
  DeluxeRoom(super.number, super.price);
  
  @override
  String getRoomType() => 'Делюкс';
}

class SuiteRoom extends Room {
  SuiteRoom(super.number, super.price);
  
  @override
  String getRoomType() => 'Люкс';
}

class Booking {
  final Room room;
  final Guest guest;
  final DateTime checkIn;
  final DateTime checkOut;
  Payment? payment;
  
  Booking({
    required this.room,
    required this.guest,
    required this.checkIn,
    required this.checkOut,
    this.payment,
  });
  
  bool isActive() {
    final DateTime now = DateTime.now();
    return now.isBefore(checkOut);
  }
  
  @override
  String toString() => 'Бронирование: ${room.toString()}, гость: ${guest.name}, ${checkIn.toString().substring(0, 10)} - ${checkOut.toString().substring(0, 10)}';
}

class Payment {
  final double amount;
  final DateTime date;
  final String method;
  
  Payment(this.amount, this.date, this.method);
  
  @override
  String toString() => 'Оплата: \$$amount, метод: $method, дата: ${date.toString().substring(0, 10)}';
}

class Hotel {
  final List<Room> rooms = [];
  final List<Booking> bookings = [];
  
  void addRoom(Room room) {
    rooms.add(room);
  }
  
  List<Room> getAvailableRooms(DateTime start, DateTime end) {
    return rooms.where((room) => room.isAvailable(start, end, bookings)).toList();
  }
}

class BookingManager {
  final Hotel hotel;
  
  BookingManager(this.hotel);
  
  Booking? createBooking(Room room, Guest guest, DateTime checkIn, DateTime checkOut) {
    if (!room.isAvailable(checkIn, checkOut, hotel.bookings)) {
      print('Комната ${room.number} недоступна на указанные даты');
      return null;
    }
    
    final Booking booking = Booking(
      room: room,
      guest: guest,
      checkIn: checkIn,
      checkOut: checkOut,
    );
    
    hotel.bookings.add(booking);
    return booking;
  }
  
  void cancelBooking(Booking booking) {
    hotel.bookings.remove(booking);
  }
  
  bool isRoomAvailable(Room room, DateTime start, DateTime end) {
    return room.isAvailable(start, end, hotel.bookings);
  }
}

class StatisticsService {
  final Hotel hotel;
  final BookingManager bookingManager;
  
  StatisticsService(this.hotel, this.bookingManager);
  
  int getFreeRoomsCount() {
    final DateTime now = DateTime.now();
    final DateTime future = DateTime(now.year, now.month, now.day + 30);
    return hotel.getAvailableRooms(now, future).length;
  }
  
  int getBookingsCountForMonth(int month, int year) {
    return hotel.bookings.where((booking) {
      return booking.checkIn.month == month && booking.checkIn.year == year;
    }).length;
  }
  
  int getBookingsCountForYear(int year) {
    return hotel.bookings.where((booking) {
      return booking.checkIn.year == year;
    }).length;
  }
  
  void getGuestsInfo() {
    final Map<Guest, int> guestBookings = {};
    
    for (final Booking booking in hotel.bookings) {
      guestBookings[booking.guest] = (guestBookings[booking.guest] ?? 0) + 1;
    }
    
    for (final MapEntry<Guest, int> entry in guestBookings.entries) {
      print('${entry.key.name}: ${entry.value} бронирований');
    }
  }
}
