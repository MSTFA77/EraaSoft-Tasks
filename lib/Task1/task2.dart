class FavoriteThings {
  String programmingLanguage;
  String color;
  int number;
  String food;

  FavoriteThings({
    required this.programmingLanguage,
    required this.color,
    required this.number,
    required this.food,
  });
  factory FavoriteThings.fromMap(Map<String, dynamic> data) {
    return FavoriteThings(
      programmingLanguage: data['language'] ?? 'Unknown',
      color: data['color'] ?? 'Unknown',
      number: data['number'] ?? 0,
      food: data['food'] ?? 'Unknown',
    );
  }
  void printFavorites() {
    dynamic items = {
      'Favorite Language': programmingLanguage,
      'Favorite Color': color,
      'Favorite Number': number,
      'Favorite Food': food,
    };
    print("My Favorites :");
    items.forEach((key, value) {
      print("$key:$value");
    });
  }
}

class Data{
    Map<String, dynamic> myData = {
    'language': 'Dart',
    'color': 'Blue',
    'number': 7,
    'food': 'Pizza',
  };
}

void main(){
        Data data = Data();
        FavoriteThings favorites = FavoriteThings.fromMap(data.myData);
        favorites.printFavorites();

}

