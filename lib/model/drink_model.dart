class DrinkModel {
  final String image;
  final String name;
  final String description;
  final String salary;

  DrinkModel( { required this.salary,
    required this.image,
    required this.name,
    required this.description,
  });
  static List<DrinkModel> drink = [
    DrinkModel(
      image: 'Assets/image/drinks/Chocolate.png',
      name: 'Chocolate',
      description: '20 Flavors of your drink',
      salary: '€5'
    ),
    DrinkModel(
      image: 'Assets/image/drinks/Brownie Island.png',
      name: 'Brownie Island',
      description: '30 Flavors of your drink',
        salary: '€10'
    ),
    DrinkModel(
      image: 'Assets/image/drinks/Banana.png',
      name: 'Banana',
      description: '9 Flavors of your drink',
        salary: '€15'
    ),
    DrinkModel(
      image: 'Assets/image/drinks/Peanut Butter.png',
      name: 'Peanut Butter',
      description: '5 Flavors of your drink',
        salary: '€30'
    ),
    DrinkModel(
      image: 'Assets/image/drinks/Salted Caramel.png',
      name: 'Salted Caramel',
      description: '20 Flavors of your drink',
        salary: '€5'
    ),
    DrinkModel(
      image: 'Assets/image/drinks/Strawberry.png',
      name: 'Strawberry',
      description: '10 Flavors of your drink',
        salary: '€55'
    ),
    DrinkModel(
      image: 'Assets/image/drinks/Chocolate.png',
      name: 'Chocolate',
      description: '20 Flavors of your drink',
        salary: '€30'
    ),
    DrinkModel(
      image: 'Assets/image/drinks/Brownie Island.png',
      name: 'Brownie Island',
      description: '30 Flavors of your drink',
        salary: '€5'
    ),
    DrinkModel(
        image: 'Assets/image/drinks/Banana.png',
        name: 'Banana',
        description: '9 Flavors of your drink',
        salary: '€15'
    ),
    DrinkModel(
        image: 'Assets/image/drinks/Peanut Butter.png',
        name: 'Peanut Butter',
        description: '5 Flavors of your drink',
        salary: '€30'
    ),
    DrinkModel(
        image: 'Assets/image/drinks/Salted Caramel.png',
        name: 'Salted Caramel',
        description: '20 Flavors of your drink',
        salary: '€5'
    ),
  ];
}
