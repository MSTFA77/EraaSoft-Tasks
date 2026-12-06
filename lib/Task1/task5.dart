class Movies {
  Map<String, dynamic> movies = {
    'Interstellar': {
      'releaseYear': 2014,
      'rating': 8.7,
      'netflixAvailable': true,
      'mainActors': 5,
    },
    'Inception': {
      'releaseYear': 2010,
      'rating': 8.8,
      'netflixAvailable': false,
      'mainActors': 6,
    },
    'The Dark Knight': {
      'releaseYear': 2008,
      'rating': 9.0,
      'netflixAvailable': true,
      'mainActors': 4,
    },
  };
}

class MovieManager {
  Movies model;

  MovieManager(this.model);

  void searchMovie(String movieName) {
    if (model.movies.containsKey(movieName)) {
      var movie = model.movies[movieName];

      print('''
========== MOVIE SUMMARY ==========
Movie: $movieName
Release Year: ${movie['releaseYear']}
Rating: ${movie['rating']}/10
Netflix: ${movie['netflixAvailable'] ? 'Available' : 'Not Available'}
Main Actors: ${movie['mainActors']}
===================================
''');
    } else {
      print('Movie "$movieName" not found!');
    }
  }
}
void main(){

    Movies movies = Movies();
    MovieManager movieManager = MovieManager(movies);
    movieManager.searchMovie('Interstellar');
}