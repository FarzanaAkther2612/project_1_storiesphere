import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:storiesphere/model/book_model.dart';
import 'package:storiesphere/pages/bookdetail.dart';


class BookProgressPage extends StatefulWidget {
  final List<Book> books;
  final int initialIndex;
  const BookProgressPage({super.key, required this.books, required this.initialIndex});

  @override
  State<BookProgressPage> createState() => _BookProgressPageState();
}

class _BookProgressPageState extends State<BookProgressPage> {
  late PageController _pageController;
  @override
  void initState(){
    super.initState();
    _pageController = PageController(initialPage: widget.initialIndex);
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
              boxShadow: [
                BoxShadow(
                  color: Colors.black26,
                  offset: Offset(-5, 2),
                  blurRadius: 10,
                  spreadRadius: 2,
                ),
              ]
            ),
            child: IconButton(onPressed: (){
              Navigator.pop(context);
            },
             icon: Icon(Icons.arrow_back_rounded,
             color: Colors.white60,
             size: 35)),
          ),

        SizedBox(height: 50),
           Expanded(
            child: PageView.builder(
              controller: _pageController,
              itemCount: widget.books.length,
              itemBuilder: (context, index){
              final book = widget.books[index];
              double progress = book.pages == 0 ? 0.0 : book.pagesRead/ book.pages;

                return Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  //books cover
                SizedBox( 
                  height: 400,
                  child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    GestureDetector(
                      onLongPress: (){
                        Navigator.push(context, 
                        MaterialPageRoute(builder: (context) => BookDetailPage(book: book)));
                      },
                      child: Container(
                          height: 309.98,
                          width: 194.67,
                          decoration: BoxDecoration(
                          image: DecorationImage(
                          image: NetworkImage(book.imageURL),
                          fit: BoxFit.cover),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black26,
                              offset: Offset(4, 4),
                              blurRadius: 10,
                            )
                          ]
                          ),
                      ),
                    ),
                      //books border
                    Container(
                        height: 306.88,
                        width: 14.79,
                        decoration: BoxDecoration(
                          color: Colors.brown.shade100,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black26,
                              offset: Offset(3, 3),
                              blurRadius: 8,
                            )
                          ]
                        ),
                    ),   
                        ],
                      ),
                    ),
                  
                  SizedBox(height: 20),
                  SizedBox(
                    width: MediaQuery.of(context).size.width - 40,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Text(
                          book.name, style: GoogleFonts.hind(
                            fontSize: 32,
                            fontWeight: FontWeight.w600,
                            foreground: Paint()
                            ..style = PaintingStyle.stroke
                            ..strokeWidth = 1
                            ..color = Colors.black,
                          ),
                          textAlign: TextAlign.center,
                          overflow: TextOverflow.ellipsis,
                          maxLines: 3,
                        ),
                      
                    Text(
                        book.name, style: GoogleFonts.hind(
                          fontSize: 32,
                          fontWeight: FontWeight.w600,
                          color: Color(0xB3797371),
                        ),
                        textAlign: TextAlign.center,
                        overflow: TextOverflow.ellipsis,
                        maxLines: 3,
                      ),
                    ],
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    book.author, style: GoogleFonts.hind(
                      fontWeight: FontWeight.w600,
                      fontSize: 18,
                      color: Color(0xFF797371).withOpacity(0.35),
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 45),
                  Text(
                    "${(progress * 100).toInt()}%",
                    style: GoogleFonts.hind(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Color(0xB3797371),
                    ),
                  ),
                  
                  SizedBox(height: 11),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      LinearPercentIndicator(
                        animation: true,
                        animationDuration: 1000,
                        width: 300,
                        lineHeight: 10,
                        barRadius: Radius.circular(7),
                        percent: progress,
                        progressColor: Color(0xFF4C406E).withOpacity(0.60),
                        backgroundColor: Color(0xFF6C5F8D).withOpacity(0.20),
                      ),
                    ],
                  ),
                
                  
                ],
            );
          })
         )
        ],
      )
    );
  }
}