import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:storiesphere/model/book_model.dart';
import 'package:storiesphere/pages/book_progress_page.dart';
import 'package:flutter_inner_shadow/flutter_inner_shadow.dart';
import 'package:storiesphere/pages/homepage.dart';
import 'package:storiesphere/pages/overlay.dart';
import 'package:storiesphere/services/book_db.dart';



class BookshelfPage extends StatefulWidget {
  const BookshelfPage({super.key});

  @override
  State<BookshelfPage> createState() => _BookshelfPageState();
}

class _BookshelfPageState extends State<BookshelfPage> {
 final BookDatabase _bookDatabase = BookDatabase();
 List<Book> books = [];
 bool isLoading = true;

  @override
  void initState(){
    super.initState();
    loadBooks();
  }

  Future<void> loadBooks() async{
    final fetchedBooks = await _bookDatabase.getAllBooks();
    setState(() {
      books = fetchedBooks;
      isLoading = false;
    });
  }
  
  
  
  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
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
              Navigator.pushReplacement(context, 
              MaterialPageRoute(builder: (_) => PagesOverlay()));
            },
             icon: Icon(Icons.arrow_back_rounded,
             color: Colors.white60,
             size: 35,
             )),
          ),

          SizedBox(height: 40),

          Expanded(
            child: isLoading
            ? Center(child: CircularProgressIndicator(),)
            : books.isEmpty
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
                  (books.length/3).ceil(), 
                   (rowIndex){
                    final int startIndex = rowIndex * 3;
                    final int endIndex = (startIndex + 3 > books.length)
                    ? books.length
                    : startIndex + 3;
                    final rowBooks = books.sublist(startIndex, endIndex);
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 28),
                      child: Column(
                        children: [
                          Stack(
                            clipBehavior: Clip.none,
                            //shelf
                            children: [
                              Positioned(
                                bottom:  0,
                                left: (MediaQuery.of(context).size.width - 400)/2,
                                
                                child: InnerShadow(
                                  shadows: [
                                    Shadow(
                                      color: Colors.black.withOpacity(0.25),
                                      offset: Offset(0, 2),
                                      blurRadius: 4,
                                    )
                                  ],
                                  child: Container(
                                    width: 400,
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
                                     ]
                                     
                                    ),
                                  ),
                                ),
                              ),
                              
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: rowBooks.map((book){
                                  return GestureDetector(
                                    onTap: (){
                                      Navigator.push(context,
                                      MaterialPageRoute(
                                        builder: (context) => BookProgressPage(books: books, 
                                        initialIndex: books.indexOf(book))));
                                    },

                                    //delete option

                                    onLongPress: (){
                                      showDialog(context: context, 
                                      builder: (context) => AlertDialog(
                                        title: Text("Delete '${book.name}?",
                                        style: GoogleFonts.hind(
                                          color: Color(0xFF2E2521).withOpacity(0.8),
                                          fontSize: 20,
                                          fontWeight: FontWeight.bold,
                                        )),
                                        content: Text("Are you sure you want to remove this book?",
                                        style: GoogleFonts.hind(
                                          color: Color(0xFF2E2521).withOpacity(0.6),
                                          fontSize: 18,
                                          fontWeight: FontWeight.w400,
                                        )),
                                        actions: [TextButton(
                                         onPressed: () => Navigator.pop(context),
                                         child: Text("Cancel")),
                                        TextButton(onPressed: () async {
                                          Navigator.pop(context);
                                          setState(() {
                                            books.remove(book); //removed from local list
                                          });
                                          await _bookDatabase.deleteBook(book.id); //removed from database
                                        }, 
                                        child: Text("Delete", 
                                        style: TextStyle(
                                          color: Colors.red,
                                        ),))
                                        ],
                                      ));
                                    },
                                    child: SizedBox(
                                      width: 93.67 + 7.12,
                                      height: 149.27,
                                      child: Stack(
                                        clipBehavior: Clip.none,
                                        // book back cover
                                        children: [
                                          Positioned(
                                            left: 93.67+1,
                                            bottom: 12,
                                            child: InnerShadow(
                                              shadows: [
                                                Shadow(
                                                  color: Colors.black.withOpacity(0.25),
                                                  offset: Offset(0, 2),
                                                  blurRadius: 4,
                                                )
                                              ],
                                              child: Container(
                                                width: 7.12,
                                                height: 147.78,
                                                decoration: BoxDecoration(
                                                  gradient: LinearGradient(
                                                    begin: Alignment.topCenter,
                                                    end: Alignment.bottomCenter,
                                                    colors: [
                                                      Color(0xFFDCD7D4),
                                                      Color(0xFFDCD7D4),
                                                    ]
                                                  ),
                                                  boxShadow: [
                                                    BoxShadow(
                                                      color: Colors.black.withOpacity(0.25),
                                                      offset: Offset(0, 2),
                                                      blurRadius: 4,
                                                    )
                                                  ],
                                                  borderRadius: BorderRadius.only(
                                                    topRight: Radius.circular(2),
                                                    bottomRight: Radius.circular(2)
                                                  )
                                                ),
                                              ),
                                            ),
                                          ),
                                          //book front cover
                                          Positioned(
                                            left: 0,
                                            bottom: 12,
                                            child: Container(
                                              width: 93.67,
                                              height: 149.27,
                                              decoration: BoxDecoration(
                                                borderRadius: BorderRadius.only(
                                                  topRight: Radius.circular(2),
                                                  bottomRight: Radius.circular(2)
                                                ),
                                                boxShadow: [
                                                  BoxShadow(
                                                    color: Colors.black.withOpacity(0.25),
                                                    offset: Offset(0, 4),
                                                    blurRadius: 6,
                                                  )
                                                ],
                                                image: DecorationImage(
                                                  image: NetworkImage(book.imageURL),
                                                  fit: BoxFit.cover),
                                              ),
                                            ),
                                          )
                                        ],
                                      )
                                      
                                    ),
                                  );
                                }).toList(),
                                ),
                               
                                
                            ],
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