
abstract class Animal {
  String _name;

  // Constructor
  Animal(this._name);

  void makeSound();

  String getName() => _name;
}

// Lion Class
class Lion extends Animal {
  double _maneSize;

  Lion(String name, this._maneSize) : super(name);

  double get maneSize => _maneSize;

  set maneSize(double size) {
    if (size >= 0) {
      _maneSize = size;
    } else {
      print("Mane size cannot be negative.");
    }
  }

  @override
  void makeSound() {
    print("Lion Sound");
  }
}

// Elephant Class
class Elephant extends Animal {
  double _trunkLength; // private property

  Elephant(String name, this._trunkLength) : super(name);


  double get trunkLength => _trunkLength;

  set trunkLength(double length) {
    if (length >= 0) {
      _trunkLength = length;
    } else {
      print("Trunk length cannot be negative.");
    }
  }

  @override
  void makeSound() {
    print("Elephant sound");
  }
}

// Parrot Class
class Parrot extends Animal {
  int _vocabularySize; // private property

  Parrot(String name, this._vocabularySize) : super(name);

  // Getter & Setter with validation
  int get vocabularySize => _vocabularySize;

  set vocabularySize(int size) {
    if (size >= 0) {
      _vocabularySize = size;
    } else {
      print("Vocabulary size cannot be negative.");
    }
  }

  @override
  void makeSound() {
    print("Parrot sound");
  }
}

// Main Function
void main() {

  List<Animal> zoo = [];


  zoo.add(Lion("Lion", 25.5));
  zoo.add(Elephant("Elephant", 6.2));
  zoo.add(Parrot("Parrot", 50));

  // Loop through and display details
  for (var animal in zoo) {
    print("\nAnimal Name: ${animal.getName()}");

    if (animal is Lion) {
      print("Mane Size: ${animal.maneSize} cm");
    } else if (animal is Elephant) {
      print("Trunk Length: ${animal.trunkLength} ft");
    } else if (animal is Parrot) {
      print("Vocabulary Size: ${animal.vocabularySize} words");
    }

    animal.makeSound();

  }
}
