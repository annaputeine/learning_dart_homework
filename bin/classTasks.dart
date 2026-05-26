abstract class Vehicle {
  late int _maxSpeed;
  late String _model;
  late String _color;

  Vehicle({
    required int maxSpeed,
    required String model,
    required String color,
  }) {
    _maxSpeed = maxSpeed;
    _model = model;
    _color = color;
  }

  int get maxSpeed => _maxSpeed;

  set max_Speed(int value) {
    _maxSpeed = value;
  }

  String get model => _model;

  set model(String value) {
    _model = value;
  }

  String get color => _color;

  set color(String value) {
    _color = value;
  }

  bool isValidSpeed(int value) => value < _maxSpeed;
}

class Bus extends Vehicle {
  Bus({
    required this.seatingCapacity,
    required int maxSpeed,
    required String model,
    required String color,
  }) : super(
         maxSpeed: maxSpeed,
         model: model,
         color: color,
       );

  final int seatingCapacity;
  late int _filledSeatCount;

  int get filledSeatCount => _filledSeatCount;

  set filledSeatCount(int value) {
    if (value <= seatingCapacity) {
      _filledSeatCount = value;
    } else {
      throw Exception("Not enough space");
    }
  }
}

class Car extends Vehicle {
  Car({
    required this.registrationNumber,
    required int maxSpeed,
    required String model,
    required String color,
  }) : super(
         maxSpeed: maxSpeed,
         model: model,
         color: color,
       );

  final int registrationNumber;
}

enum LicenceType { car, bus }

class Driver {
  late String name;
  late LicenceType licence;
  late List<Vehicle> ownedVehicles;

  bool canDriveVehicle(Vehicle vehicle) {
    if (vehicle is Car && licence == LicenceType.car) {
      return true;
    }
    if (vehicle is Bus && licence == LicenceType.bus) {
      return true;
    }
    return false;
  }

  void addVehicle(Vehicle vehicle) => ownedVehicles.add(vehicle);

  void removeVehicle(String name) => ownedVehicles.removeWhere((vehicle) => vehicle.model == name);
}
