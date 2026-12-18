import 'dart:io';

void main() {

  
  List<List<String>> seats = [
    ['E', 'E', 'E', 'E', 'E'],
    ['E', 'E', 'E', 'E', 'E'],
    ['E', 'E', 'E', 'E', 'E'],
    ['E', 'E', 'E', 'E', 'E'],
    ['E', 'E', 'E', 'E', 'E']
  ];

  
  Map<String, String> bookings = {};

  print("Welcome To Our Theater");

  while (true) {

    print("\npress 1 to book new seat");
    print("press 2 to show theater seats");
    print("press 3 to show users data");
    print("press 4 to exit");

    String choice = stdin.readLineSync()!;

  
    if (choice == '1') {

      print("Enter row (1-5) or exit:");
      String rowInput = stdin.readLineSync()!;

      if (rowInput == 'exit') {
        continue;
      }

      int row = int.parse(rowInput);

      print("Enter column (1-5):");
      int col = int.parse(stdin.readLineSync()!);

      if (row >= 1 && row <= 5 && col >= 1 && col <= 5) {

        if (seats[row - 1][col - 1] == 'E') {

          print("Enter your name:");
          String name = stdin.readLineSync()!;

          print("Enter your phone number:");
          String phone = stdin.readLineSync()!;

          seats[row - 1][col - 1] = 'B';

          bookings["$row,$col"] = "$name - $phone";

          print("Seat booked successfully!");

        } else {
          print("This seat is already booked!");
        }

      } else {
        print("Invalid row or column!");
      }
    }

  
    else if (choice == '2') {

      print("Theater Seats:");

      for (int i = 0; i < 5; i++) {

        for (int j = 0; j < 5; j++) {
          print(seats[i][j]);
        }

        print("");
      }
    }

    
    else if (choice == '3') {

      print("Users Booking Details:");

      if (bookings.isEmpty) {
        print("No bookings yet!");
      } else {

        bookings.forEach((seat, user) {
          print("Seat $seat: $user");
        });

      }
    }

    
    else if (choice == '4') {

      print("See You Back");
      break;

    }

    else {
      print("Invalid choice!");
    }
  }
}