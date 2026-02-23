import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:storiesphere/model/book_model.dart';
import 'package:storiesphere/pages/search_page.dart';

class BookshelfPage extends StatefulWidget {
  const BookshelfPage({super.key});

  @override
  State<BookshelfPage> createState() => _BookshelfPageState();
}

class _BookshelfPageState extends State<BookshelfPage> {
  List<Book> _bookshelf = [];

  void _openSearchPage() async{
    final Book? selectedBook = await Navigator.push(context, 
     MaterialPageRoute(builder: (context) => SearchPage()));
     if(selectedBook != null){
      setState(() {
        _bookshelf.add(selectedBook);
      });
     }
  }
  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: _openSearchPage,
        child: Icon(Icons.add),),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 60),
          Container(
            height: 65,
            width: 70,
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary,
              borderRadius: BorderRadius.only(
                topRight: Radius.circular(40),
                bottomRight: Radius.circular(40),
              ),
             boxShadow: [BoxShadow(
              color: Colors.black26,
              offset: Offset(-5, 2),
              blurRadius: 10,
              spreadRadius: 2,
             ),]
            ),
            child: IconButton(onPressed: (){
              Navigator.pop(context);
            },
             icon: Icon(Icons.arrow_back_rounded,
             color: Colors.white60,
             size: 35,
             )),
          ),

          SizedBox(height: 40),

          Expanded(
            child: _bookshelf.isEmpty
            ? Center(
              child: Text("No books added yet!",
              style: GoogleFonts.hind(
                fontSize: 16,
                color: Color(0xFF797371),
              )),
              )
            : SingleChildScrollView(
              child: Column(
                children: List.generate(
                  (_bookshelf.length/3).ceil(), 
                   (rowIndex){
                    final int startIndex = rowIndex * 3;
                    final int endIndex = (startIndex + 3 > _bookshelf.length)
                    ? _bookshelf.length
                    : startIndex + 3;
                    final rowBooks = _bookshelf.sublist(startIndex, endIndex);
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: rowBooks.map((book){
                              return SizedBox(
                                width: 93.67,
                                height: 149.27,
                                child: Image.network(
                                  book.imageURL,
                                  fit: BoxFit.cover,
                                ),
                              );
                            }).toList(),
                            ),
                            SizedBox(height: 10),
                            Container(
                              width: 420,
                              height: 12,
                              decoration: BoxDecoration(
                                color: Color(0xFFDCD7D4),
                                borderRadius: BorderRadius.circular(3),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.25),
                                    offset: Offset(0, 2),
                                    blurRadius: 4,
                                  )
                                ]),
                              ),
                        ],
                      ),
                    );
                   }),
              ),
            )
            ),
           
        ],
    
        
      ),
    );
  }
}