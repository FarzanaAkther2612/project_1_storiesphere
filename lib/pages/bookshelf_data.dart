import 'package:storiesphere/model/book_model.dart';
class BookshelfData {
  static final BookshelfData _instance = BookshelfData._internal();

  factory BookshelfData(){
    return _instance;
  }
  BookshelfData._internal();
  List <Book> books = [];

  
}
