import 'package:flutter/material.dart';
import 'package:storiesphere/components/searchresult_tile.dart';
import 'package:storiesphere/model/book_model.dart';
import 'package:storiesphere/pages/overlay.dart';
import 'package:storiesphere/services/book_service.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {

  final BookService _bookService = BookService();
  final TextEditingController _searchController = TextEditingController();

  List<Book> _searchResults = [];
  bool _isLoading = false;

  @override
  void dispose() {
    _searchController.dispose(); 
    super.dispose();
  }

  void _searchBooks(String searchWord) async{
    if (searchWord.isEmpty){
      setState(() {
        _searchResults = [];
        _isLoading = false;
      });
    }

    else{
      setState(() {
        _isLoading = true;
      });
      try {
      final results = await _bookService.getBooks(searchWord);
      
      setState(() {
        _searchResults = results;
        _isLoading = false;
      });

    } catch (e) {
      print("Search error: $e");
      setState(() {
        _isLoading = false;
      });
    }
    }

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 60.0,
          ),

          Row(
            children: [
              Container(
              alignment: Alignment.center,
              height: 65.0,
              width: 70.0,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary,
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(40.0),
                  bottomRight: Radius.circular(40.0),
                ),
                boxShadow: [
                  BoxShadow(
                  color: Colors.black26,
                  offset: Offset(-5, 2)  ,
                  blurRadius: 10.0,
                  spreadRadius: 2.0,
                  )
                ]
              ),
              child: IconButton(
               onPressed: (){
                Navigator.pop(context); //change to pop later
               },
               icon: Icon(
                Icons.arrow_back_rounded,
                color: Colors.white60,
                size: 35.0,
                ),
                )
            ),

            SizedBox(width: 40.0,),

            Text("Search a Book!"),
            ]
          ),

          SizedBox(
            height: 35.0,
          ),

          Padding(
            padding: EdgeInsets.symmetric(horizontal: 18.0),
            child: SearchBar(
              leading: Icon(Icons.search_rounded, color: Colors.black54,),
              hintText: "Enter a book title...",
              hintStyle: WidgetStatePropertyAll(Theme.of(context).textTheme.labelSmall),
              backgroundColor: WidgetStatePropertyAll(Colors.white.withValues(alpha: 0.85)),
              elevation: WidgetStatePropertyAll(3),
              padding: WidgetStatePropertyAll(EdgeInsets.symmetric(horizontal: 20.0)),

              controller: _searchController,
              trailing: [
                if(_searchController.text.isNotEmpty)
                IconButton(
                  onPressed: (){
                    _searchController.clear();
                    _searchBooks("");
                  }, 
                  icon: Icon(Icons.clear_rounded)
                  )
                ],
              onChanged: (value) => _searchBooks(value),

            ),
          ),

          Expanded(
            child: _isLoading ? Center(child: CircularProgressIndicator(),)
            : _searchResults.isEmpty 
            ? Center( child: Text(_searchController.text.isEmpty ? "Start typing to search" : "No books found", 
                      style: Theme.of(context).textTheme.labelSmall,),) 
            : ListView.builder(
              itemCount: _searchResults.length,
              itemBuilder: (context, index){
                return GestureDetector(
                  onTap: (){
                    Navigator.pop(context, _searchResults[index]);
                  },
                  child: SearchresultTile(
                    bookName: _searchResults[index].name, 
                    authorName: _searchResults[index].author, 
                    bookCover: _searchResults[index].imageURL,
                    ),
                );
              }
              )
            ),
        ],
      ),
    );
  }
}