class Movie {
  String title;
  String description;
  double rating;
  String posterLink;

  Movie({
    required this.title,
    required this.description,
    required this.rating,
    required this.posterLink,
  });

  factory Movie.fromJson(Map<String, dynamic> json) => Movie(
    title: json["title"],
    description: json["description"],
    rating: json["rating"]?.toDouble(),
    posterLink: json["poster_link"],
  );

  Map<String, dynamic> toJson() => {
    "title": title,
    "description": description,
    "rating": rating,
    "poster_link": posterLink,
  };
}
