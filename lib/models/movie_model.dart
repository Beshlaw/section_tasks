// To parse this JSON data, do
//
//     final movieModel = movieModelFromJson(jsonString);

import 'dart:convert';

MovieModel movieModelFromJson(String str) =>
    MovieModel.fromJson(json.decode(str));

String movieModelToJson(MovieModel data) => json.encode(data.toJson());

class MovieModel {
  bool ok;
  List<Description> description;
  int errorCode;

  MovieModel({
    required this.ok,
    required this.description,
    required this.errorCode,
  });

  factory MovieModel.fromJson(Map<String, dynamic> json) => MovieModel(
    ok: json["ok"],
    description: List<Description>.from(
      json["description"].map((x) => Description.fromJson(x)),
    ),
    errorCode: json["error_code"],
  );

  Map<String, dynamic> toJson() => {
    "ok": ok,
    "description": List<dynamic>.from(description.map((x) => x.toJson())),
    "error_code": errorCode,
  };
}

class Description {
  String title;
  int year;
  String imdbId;
  int rank;
  String actors;
  String aka;
  String imdbUrl;
  String imdbIv;
  String imgPoster;
  int photoWidth;
  int photoHeight;

  Description({
    required this.title,
    required this.year,
    required this.imdbId,
    required this.rank,
    required this.actors,
    required this.aka,
    required this.imdbUrl,
    required this.imdbIv,
    required this.imgPoster,
    required this.photoWidth,
    required this.photoHeight,
  });

  factory Description.fromJson(Map<String, dynamic> json) => Description(
    title: json["#TITLE"],
    year: json["#YEAR"],
    imdbId: json["#IMDB_ID"],
    rank: json["#RANK"],
    actors: json["#ACTORS"],
    aka: json["#AKA"],
    imdbUrl: json["#IMDB_URL"],
    imdbIv: json["#IMDB_IV"],
    imgPoster: json["#IMG_POSTER"],
    photoWidth: json["photo_width"],
    photoHeight: json["photo_height"],
  );

  Map<String, dynamic> toJson() => {
    "#TITLE": title,
    "#YEAR": year,
    "#IMDB_ID": imdbId,
    "#RANK": rank,
    "#ACTORS": actors,
    "#AKA": aka,
    "#IMDB_URL": imdbUrl,
    "#IMDB_IV": imdbIv,
    "#IMG_POSTER": imgPoster,
    "photo_width": photoWidth,
    "photo_height": photoHeight,
  };
}
