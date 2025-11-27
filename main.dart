import 'dart:io';

// Default Constructor
class EasyCab {
  String name;
  int farePerKm;

  EasyCab(this.name, this.farePerKm);

  // OOP METHOD
  int getFare(int distance) => farePerKm * distance;
}

// FUNCTION
String input(String msg) {
  stdout.write(msg);
  return stdin.readLineSync()!;
}

void main() {
  // LIST 
  List<EasyCab> Cab = [
    EasyCab("Mini Cab", 20),
    EasyCab("Air Conditioned Cab", 15),
    EasyCab("Premium Cab", 10),
  ];

  print("=== EasyCab Booking Simulator ===");

  // LOOP
  for (int i = 0; i < Cab.length; i++) {
    print("${i + 1}. ${Cab[i].name} - Rs 100 ${Cab[i].farePerKm}/km");
  }

  int a = int.parse(input("Choose taxi (1-${Cab.length}): "));
  int b = int.parse(input("Enter distance (km): "));

  EasyCab selected = Cab[a - 1]; 

  //  OOP METHOD
  int totalFare = selected.getFare(b);

  print("Booking Summary");
  print("Taxi: ${selected.name}");
  print("Distance: $b km");
  print("Total Fare: Rs $totalFare");
}