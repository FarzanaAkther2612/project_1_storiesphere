class Book {
  String id;
  String name;
  String author;
  String description;
  String publishedDate;
  String imageURL;
  double rating;
  int pages;
  bool isFiction;
  List<String> genre;
  double progress;

  Book (
    {
    required this.id,
    required this.name,
    required this.author,
    required this.description,
    required this.publishedDate,
    required this.imageURL,
    required this.rating,
    required this.pages,
    required this.isFiction,
    required this.genre,
    this.progress = 0.0,
   
  }
  );

  factory Book.fromJson(Map<String, dynamic> json) {
    final info = json['volumeInfo'];
    final categories = List<String>.from(info['categories'] ?? []);

    bool checkFiction = categories.any((c) => c.toLowerCase().contains('fiction'));

    return Book(
      id: json['id'], 
      name: info['title'], 
      author: (info['authors'] as List<dynamic>?)?.join(', ') ?? 'Unknown Author', 
      description: info['description'] ?? 'No description available', 
      publishedDate: info['publishedDate'] ?? 'Date Unknown',
      imageURL: info['imageLinks']?['thumbnail']?.replaceFirst('http', 'https') ?? '', 
      rating: (info['averageRating'] ?? 0.0).toDouble(),
      pages: info['pageCount'] ?? 0, 
      isFiction: checkFiction, 
      genre: categories.isEmpty ? ['General'] : categories
        .expand((c) => c.split(' / ')) // This breaks "Fiction / Mystery" into ["Fiction", "Mystery"]
        .map((e) => e.trim())          // Removes accidental whitespac                  // (Optional) avoids "Fiction", "Fiction"
        .toList(),
      );
  }

  

}