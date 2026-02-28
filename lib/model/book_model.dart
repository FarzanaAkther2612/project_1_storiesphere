class Book {
  String id;
  String? userId;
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
  int pagesRead;
  bool wishlisted;
  double userRating;
  String? readingStatus;
  String? startDate;
  String? endDate;
  String? bookType;
  List<String> reviews;

  Book({
    required this.id,
    this.userId,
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
    this.pagesRead = 0,
    this.wishlisted = false,
    this.userRating = 0.0,
    this.readingStatus,
    this.startDate,
    this.endDate,
    this.bookType,
<<<<<<< HEAD
    this.reviews = const [],
   
  }
  );
=======
  });
>>>>>>> ac015e2 (helo)

  factory Book.fromJson(Map<String, dynamic> json) {
    final info = json['volumeInfo'];
    final categories = List<String>.from(info['categories'] ?? []);

    bool checkFiction = categories.any(
      (c) => c.toLowerCase().contains('fiction'),
    );

    return Book(
      id: json['id'],
      name: info['title'],
      author:
          (info['authors'] as List<dynamic>?)?.join(', ') ?? 'Unknown Author',
      description: info['description'] ?? 'No description available',
      publishedDate: info['publishedDate'] ?? 'Date Unknown',
      imageURL:
          info['imageLinks']?['thumbnail']?.replaceFirst('http', 'https') ?? '',
      rating: (info['averageRating'] ?? 0.0).toDouble(),
<<<<<<< HEAD
      pages: info['pageCount'] ?? 0, 
      isFiction: checkFiction, 
      genre: categories.isEmpty ? ['General'] : categories
        .expand((c) => c.split(' / ')) 
        .toList(),
      reviews: [],
      );
=======
      pages: info['pageCount'] ?? 0,
      isFiction: checkFiction,
      genre: categories.isEmpty
          ? ['General']
          : categories
                .expand((c) => c.split(' / '))
                .map((e) => e.trim())
                .toList(),
    );
>>>>>>> ac015e2 (helo)
  }

  factory Book.fromMap(Map<String, dynamic> map) {
    return Book(
      id: map['book_id'] ?? '',
      userId: map['user_id'],
      name: map['book_name'] ?? '',
      author: map['author'] ?? '',
      description: map['description'] ?? '',
      publishedDate: map['published_date'] ?? '',
      imageURL: map['book_cover'] ?? '',
      rating: (map['rating'] ?? 0.0).toDouble(),
      pages: map['total_pages'] ?? 0,
      isFiction: map['is_fiction'] ?? false,
      genre: List<String>.from(map['genre'] ?? []),
      progress: (map['progress'] ?? 0.0).toDouble(),
      pagesRead: map['pages_read'] ?? 0,
      wishlisted: map['wishlisted'] ?? false,
      userRating: (map['user_rating'] ?? 0.0).toDouble(),
      readingStatus: map['reading_status'] ?? 'To Read',
      startDate: map['start_date'],
      endDate: map['end_date'],
      bookType: map['book_type'],
<<<<<<< HEAD
      reviews: List<String>.from(map['reviews'] ?? []),
      );
  }

  Map<String, dynamic> toMap() {
  return {
    'book_id': id,
    'book_name': name,
    'author': author,
    'description': description,
    'published_date': publishedDate,
    'book_cover': imageURL,
    'rating': rating,
    'total_pages': pages,
    'is_fiction': isFiction,
    'genre': genre,   //this much we get from book model
    'progress': progress, //from here is data taht is input by user
    'pages_read': pagesRead,
    'wishlisted': wishlisted,
    'user_rating': userRating,
    'reading_status': readingStatus,
    'start_date': startDate,
    'end_date': endDate,
    'book_type': bookType,
    'reviews': reviews,
  };
=======
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'book_id': id,
      'user_id': userId,
      'book_name': name,
      'author': author,
      'description': description,
      'published_date': publishedDate,
      'book_cover': imageURL,
      'rating': rating,
      'total_pages': pages,
      'is_fiction': isFiction,
      'genre': genre, //this much we get from book model
      'progress': progress, //from here is data taht is input by user
      'pages_read': pagesRead,
      'wishlisted': wishlisted,
      'user_rating': userRating,
      'reading_status': readingStatus,
      'start_date': startDate,
      'end_date': endDate,
      'book_type': bookType,
    };
  }
>>>>>>> ac015e2 (helo)
}
