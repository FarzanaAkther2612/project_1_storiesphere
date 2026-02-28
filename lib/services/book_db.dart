
import 'package:storiesphere/model/book_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class BookDatabase {
  final _supabase = Supabase.instance.client;

  String? get userId => _supabase.auth.currentUser!.id;

  //add book 
  Future<void> addBook(Book book) async{
    if(userId == null) throw Exception("User not logged in");

    final data = book.toMap();
    data['user_id'] = userId;
    

    await _supabase.from('books').upsert(data);
  }

  //read
  Future<List<Book>> getAllBooks() async{
    if (userId == null) return [];

    final response = await _supabase
    .from('books')
    .select()
    .eq('user_id', userId!);

    List<Book> books = [];

    for(var map in response){
      books.add((Book.fromMap(map)));
    }

    return books;

  }

  //delete
  Future<void> deleteBook(String bookId) async{
    if (userId == null) return;

    await _supabase.from('books').delete().eq('book_id', bookId).eq('user_id', userId!);
  }

  //update
  Future<void> updateBookFields(String bookId, Map<String, dynamic> changes) async {
  if (userId == null) return;

  await _supabase
      .from('books')
      .update(changes) 
      .eq('book_id', bookId)
      .eq('user_id', userId!);
}
}