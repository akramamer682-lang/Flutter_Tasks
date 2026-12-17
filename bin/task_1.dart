import 'dart:io';

const int rows = 5;
const int cols = 5;

void main() {
  final List<List<String>> seats = List.generate(
    rows,
    (_) => List.filled(cols, 'E'),
  );
  final Map<String, Map<String, String>> bookings = {};

  print('"Welcome To Our Theater"\n');

  while (true) {
    print('press 1 to book new seat');
    print('press 2 to show the theater seats');
    print('press 3 to show users data');
    print('press 4 to exit');
    stdout.write('input=>');

    final String? choice = stdin.readLineSync()?.trim();
    if (choice == null || choice == '4') {
      print('');
      printSeats(seats);
      print('');
      printBookings(bookings);
      print('\n"See You Back"');
      break;
    }

    switch (choice) {
      case '1':
        final bool shouldExit = bookSeat(seats, bookings);
        if (shouldExit) {
          print('');
          printSeats(seats);
          print('');
          printBookings(bookings);
          print('\n"See You Back"');
          return;
        }
        break;
      case '2':
        printSeats(seats);
        break;
      case '3':
        print('');
        printBookings(bookings);
        break;
      default:
        print('Invalid choice. Please press 1, 2, 3, or 4.');
    }

    print('');
  }
}

void printSeats(List<List<String>> seats) {
  print('Theater Seats:');
  for (final row in seats) {
    print(row.join(' '));
  }
}

void printBookings(Map<String, Map<String, String>> bookings) {
  print('Users Booking Details:');
  if (bookings.isEmpty) {
    print('No bookings yet.');
    return;
  }
  bookings.forEach((seatPos, userData) {
    print('Seat $seatPos: ${userData['name']} - ${userData['phone']}');
  });
}

/// Returns `true` if the user entered `'exit'` to quit the program.
bool bookSeat(
  List<List<String>> seats,
  Map<String, Map<String, String>> bookings,
) {
  int? row;
  while (row == null) {
    print("Enter row (1-$rows) or 'exit' to quit: ");
    stdout.write('input=>');
    final String? rowInput = stdin.readLineSync()?.trim();

    if (rowInput == null || rowInput.toLowerCase() == 'exit') {
      return true;
    }

    final int? parsed = int.tryParse(rowInput);
    if (parsed == null || parsed < 1 || parsed > rows) {
      print('Invalid row. Please enter a number between 1 and $rows.');
    } else {
      row = parsed;
    }
  }

  int? col;
  while (col == null) {
    print('Enter column (1-$cols): ');
    stdout.write('input=>');
    final String? colInput = stdin.readLineSync()?.trim();

    if (colInput == null) {
      return true;
    }

    final int? parsed = int.tryParse(colInput);
    if (parsed == null || parsed < 1 || parsed > cols) {
      print('Invalid column. Please enter a number between 1 and $cols.');
    } else {
      col = parsed;
    }
  }

  if (seats[row - 1][col - 1] == 'B') {
    print('Seat $row,$col is already booked! Please choose another seat.');
    return false;
  }

  String name = '';
  while (name.isEmpty) {
    print('Enter your name: ');
    stdout.write('input=>');
    final String? nameInput = stdin.readLineSync()?.trim();
    if (nameInput == null) return true;
    if (nameInput.isEmpty) {
      print('Name cannot be empty.');
    } else {
      name = nameInput;
    }
  }

  String phone = '';
  while (phone.isEmpty) {
    print('Enter your phone number: ');
    stdout.write('input=>');
    final String? phoneInput = stdin.readLineSync()?.trim();
    if (phoneInput == null) return true;
    if (phoneInput.isEmpty) {
      print('Phone number cannot be empty.');
    } else {
      phone = phoneInput;
    }
  }

  seats[row - 1][col - 1] = 'B';
  bookings['$row,$col'] = {
    'name': name,
    'phone': phone,
  };

  print('Seat booked successfully!');
  return false;
}
