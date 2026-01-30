class Book {
  String id;
  String name;
  String author;
  String imageURL;

  Book (
    this.id,
    this.name,
    this.author,
    this.imageURL,
  );

  static List<Book> generateBooks() {
  return [
    Book('1', 'Hamnet', 'Maggie O Farrell', 'https://covers.openlibrary.org/b/isbn/9781101911990-L.jpg'),
    Book('2', 'Misery', 'Stephen King', 'https://covers.openlibrary.org/b/isbn/9781501143106-L.jpg'),
    Book('3', 'Tales of Time and Space', 'H.G. Wells', 'https://covers.openlibrary.org/b/isbn/9781420952049-L.jpg'),
    Book('4', 'The Seven Husbands of Evelyn Hugo', 'Taylor Jenkins Reid', 'https://covers.openlibrary.org/b/isbn/9781501161933-L.jpg'),
    Book('5', 'Project Hail Mary', 'Andy Weir', 'https://covers.openlibrary.org/b/isbn/9780593135204-L.jpg'),
    Book('6', 'Dune', 'Frank Herbert', 'https://covers.openlibrary.org/b/isbn/9780441172719-L.jpg'),
    Book('7', 'Lessons in Chemistry', 'Bonnie Garmus', 'https://covers.openlibrary.org/b/isbn/9780385547345-L.jpg'),
    Book('8', 'The Secret History', 'Donna Tartt', 'https://covers.openlibrary.org/b/isbn/9780679732259-L.jpg'),
    Book('9', 'Tomorrow, and Tomorrow, and Tomorrow', 'Gabrielle Zevin', 'https://covers.openlibrary.org/b/isbn/9780593321201-L.jpg'),
    Book('10', 'Norwegian Wood', 'Haruki Murakami', 'https://covers.openlibrary.org/b/isbn/9780375704079-L.jpg'),
    Book('11', 'Circe', 'Madeline Miller', 'https://covers.openlibrary.org/b/isbn/9780316556347-L.jpg'),
    Book('12', 'The Night Circus', 'Erin Morgenstern', 'https://covers.openlibrary.org/b/isbn/9780307744432-L.jpg'),
    Book('13', 'Brave New World', 'Aldous Huxley', 'https://covers.openlibrary.org/b/isbn/9780060850524-L.jpg'),
    Book('14', 'Yellowface', 'R.F. Kuang', 'https://covers.openlibrary.org/b/isbn/9780063250833-L.jpg'),
    Book('15', 'Foundation', 'Isaac Asimov', 'https://covers.openlibrary.org/b/isbn/9780553293357-L.jpg'),
  ];
}

}