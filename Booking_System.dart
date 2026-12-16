import 'dart:io';

void displaySeats(List<List<String>> seats) {
  print('Theater Seats:');

  for (int i = 0; i < 5; i++) {
    String line = '';

    for (int j = 0; j < 5; j++) {
      line += seats[i][j] + ' ';
    }

    print(line);
  }
}

bool checkSeat(List<List<String>> seats, int row, int col) {
  if (seats[row - 1][col - 1] == 'E') {
    return true;
  } else {
    return false;
  }
}

void bookSeat(
  List<List<String>> seats,
  Map<String, List<String>> bookings,
  int row,
  int col,
  String name,
  String phone,
) {
  if (row < 1 || row > 5 || col < 1 || col > 5) {
    print('Invalid seat position!');
    return;
  }

  if (checkSeat(seats, row, col)) {
    seats[row - 1][col - 1] = 'B';

    String key = '$row,$col';

    bookings[key] = [name, phone];

    print('Seat booked successfully!');
  } else {
    print('Seat is already booked!');
  }
}

void displayBookings(Map<String, List<String>> bookings) {
  print('Users Booking Details:');

  bookings.forEach((key, value) {
    print('Seat $key: ${value[0]} - ${value[1]}');
  });
}

void main() {
  List<List<String>> seats = [
    ['E', 'E', 'E', 'E', 'E'],
    ['E', 'E', 'E', 'E', 'E'],
    ['E', 'E', 'E', 'E', 'E'],
    ['E', 'E', 'E', 'E', 'E'],
    ['E', 'E', 'E', 'E', 'E'],
  ];
  int row, col;
  String name;
  String phone;
  Map<String, List<String>> bookings = {};
  while (true) {
    print("press 1 to book new seat");
    print("press 2 to show the theater seats");
    print("press 3 to show users data");
    print("press 4 to exit");
    int option = int.parse(stdin.readLineSync()!);

    switch (option) {
      case 1:
        print("Enter your name");
        name = stdin.readLineSync()!;
        print('Enter your phone');
        phone = stdin.readLineSync()!;
        print('Enter row');
        row = int.parse(stdin.readLineSync()!);
        print('Enter Column');
        col = int.parse(stdin.readLineSync()!);
        bookSeat(seats, bookings, row, col, name, phone);
        break;
      case 2:
        displaySeats(seats);
        break;
      case 3:
        displayBookings(bookings);
        break;
      case 4:
        print('"see you back" ');
        return;
    }
  }
}
