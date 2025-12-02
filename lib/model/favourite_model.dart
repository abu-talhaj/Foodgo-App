class FavouriteModel {
  String image;
  String text;
  String title;
  String subtitle;
  String rating;

  FavouriteModel({
    required this.image,
    required this.text,
    required this.title,
    required this.subtitle,
    required this.rating,
  });

  Map<String, dynamic> toMap() {
    return {
      "image": image,
      "text": text,
      "title": title,
      "subtitle": subtitle,
      "rating": rating,
    };
  }

  factory FavouriteModel.fromMap(Map data) {
    return FavouriteModel(
      image: data["image"],
      text: data["text"],
      title: data["title"],
      subtitle: data["subtitle"],
      rating: data["rating"],
    );
  }
}
