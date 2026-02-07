class Book {
  String id;
  String name;
  String author;
  String description;
  String publishedDate;
  String imageURL;
  int pages;
  bool isFiction;
  List<String> genre;

  Book (
    {
    required this.id,
    required this.name,
    required this.author,
    required this.description,
    required this.publishedDate,
    required this.imageURL,
    required this.pages,
    required this.isFiction,
    required this.genre,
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
      pages: info['pageCount'] ?? 'Unknown', 
      isFiction: checkFiction, 
      genre: categories.isEmpty ? ['General'] : categories,
      );
  }

  

}