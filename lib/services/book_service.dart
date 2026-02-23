
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:storiesphere/model/book_model.dart';

class BookService {

  String apiKey = 'AIzaSyBQ15uTjxzDGYvpQgJkk1yl1PW2W9TKBHo';

  Future<List<Book>> getBooks(String query, {String? orderSort}) async {

    final encodedQuery = Uri.encodeComponent(query);

    String apiSort = "";

    if(orderSort == "New Releases"){
      apiSort = "newest";
    }
    else{
      apiSort = "relevance";
    }


    final url = Uri.parse(
      'https://www.googleapis.com/books/v1/volumes?q=$encodedQuery+subject:fiction&orderBy=$apiSort&printType=books&maxResults=20&key=$apiKey'
    );

    try {
      final response = await http.get(url);


      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List<dynamic> items = data['items'] ?? [];
        return items.map((json) => Book.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load books');
      }
    } catch (e) {
      print('Error fetching books: $e');
      return [];
    }
  }
}
