class Destination {
  const Destination({
    required this.id,
    required this.name,
    required this.location,
    required this.description,
    required this.imageAsset,
    required this.rating,
    required this.reviewCount,
    required this.price,
    required this.duration,
    required this.highlights,
  }) : assert(rating >= 0 && rating <= 5),
       assert(reviewCount >= 0),
       assert(price >= 0);

  final String id;
  final String name;
  final String location;
  final String description;
  final String imageAsset;
  final double rating;
  final int reviewCount;
  final double price;
  final String duration;
  final List<String> highlights;

  String get nome => name;
  String get localizacao => location;
  String get descricao => description;
}
