
import 'package:flutter/material.dart';
import 'package:storiesphere/model/book_model.dart';

class BookDetailPage extends StatefulWidget {
  final Book book;

  const BookDetailPage({super.key, required this.book});

  @override
  State<BookDetailPage> createState() => BookDetailPageState();
}

class BookDetailPageState extends State<BookDetailPage> {
  @override
  Widget build(BuildContext context) {
    final book = widget.book;

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.tertiary,
      body: SingleChildScrollView(
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            //bg image
            Container(
              height: 300,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: book.imageURL.isNotEmpty ? NetworkImage(book.imageURL) : AssetImage("assets/images/bg.png"),
                  fit: BoxFit.cover
                  )
              ),
            ),
            
            //back arrow
            Padding(
              padding: const EdgeInsets.only(top: 30),
              child: Container(
                  alignment: Alignment.center,
                  height: 65.0,  
                  width: 70.0,
                  child: IconButton(
                   onPressed: (){
                    Navigator.pop(context);
                   },
                   icon: Icon(
                    Icons.arrow_back_rounded,
                    color: Colors.white70,
                    size: 35.0,
                    ),
                    )
                ),
            ),
        
            Padding(
              padding: EdgeInsets.only(top: 230),
              child: Container(
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary,
                borderRadius: BorderRadius.circular(50.0)
              ),
              child: Column(
                children: [
                  Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(width: 160.0,),
                    
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                                  SizedBox(height: 20,),
        
                                  Text(
                                  book.name, 
                                  style: Theme.of(context).textTheme.labelMedium,
                                  overflow: TextOverflow.fade,
                                  maxLines: 3,
                                  ),
                                  SizedBox(height: 2.0,),
                          
                                  Text(
                                    book.author,
                                    style: Theme.of(context).textTheme.titleSmall,
                                    overflow: TextOverflow.fade,
                                    maxLines: 3,
                                  ),
                                  SizedBox(height: 2.0,),
        
                                  Row(
                                    children: [
                                      Text(
                                        "${book.rating}",
                                        style: Theme.of(context).textTheme.labelMedium,
                                      ),
                                      SizedBox(width: 4.0,),
                                      Icon(Icons.star, color: const Color.fromARGB(162, 255, 193, 7), size: 20,)
        
                                    ],
                                  ),
                                  SizedBox(height: 2.0,),
        
                                  Row(
                                    children: [
                                      Text(
                                    "${book.pages} pages",
                                    style: Theme.of(context).textTheme.labelSmall,
                                    overflow: TextOverflow.fade,
                                    maxLines: 3,
                                  ),
                                  SizedBox(width: 6.0,),
                                  
                                  Icon(Icons.circle, size: 6.0, color: Colors.black45,),

                                  SizedBox(width: 6.0,),

                                  Text(
                                    book.publishedDate.substring(0,4),
                                    style: Theme.of(context).textTheme.labelSmall,
                                    overflow: TextOverflow.fade,
                                    maxLines: 3,
                                  ),
                                  
                                    ],
                                  ),
                                  SizedBox(height: 2.0,),
                                  
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                  SizedBox(height: 15,),

                  //genre chips
                  Row(
                    children: [
                      SizedBox(width: 30.0,),

                      Wrap(
                        alignment: WrapAlignment.start,
                        spacing: 8.0,
                        children: 
                          List.generate(
                            book.genre.length, 
                            (index) => Chip(
                              backgroundColor: Colors.white12,
                              label: Text(
                                book.genre[index],
                              )
                              )
                            )
                        ,
                      ),

                      SizedBox(width: 6.0),

                      Icon(Icons.label_outline_rounded, color: Theme.of(context).colorScheme.secondaryContainer,)
                    ],
                  ),
        
                  Divider(
                    indent: 20.0,
                    endIndent: 20.0,
                    color: Colors.black26,
                  ),
        
                  Text(
                    "Description",
                      style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20.0,10.0,20.0,10.0),
                    child: Text(
                      book.description,
                      style: Theme.of(context).textTheme.labelSmall,
                    ),
                  ),

                  Divider(
                    indent: 20.0,
                    endIndent: 20.0,
                    color: Colors.black26,
                  ),

                  Padding(
                    padding: const EdgeInsets.only(left: 30),
                    child: Align(
                      alignment: Alignment.topLeft,
                      child: Text(
                        "Reviews",
                          style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ),
                  ),
                  

                  //review text field[needs fxings]
                  Padding(
                    padding: const EdgeInsets.all(14.0),
                    child: TextField(
                      decoration: InputDecoration(
                        hint: Text("Leave a review...", style: Theme.of(context).textTheme.labelSmall,),
                        filled: true,
                        fillColor: Theme.of(context).colorScheme.secondary,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20.0),
                          borderSide: BorderSide(
                            color: Theme.of(context).colorScheme.primaryContainer,
                            width: 1.2,
                          )
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20.0),
                          borderSide: BorderSide(
                            color: Theme.of(context).colorScheme.primaryContainer,
                            width: 1.2,
                          )
                        )
                      ),
                    ),
                  ),

                  //post button[does not work yet]
                  Padding(
                    padding: const EdgeInsets.only(right: 20),
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        style: TextButton.styleFrom(
                          backgroundColor: Theme.of(context).colorScheme.primaryContainer,
                        ),
                        onPressed: (){}, 
                        child: Text("Post", style: TextStyle(color: Theme.of(context).colorScheme.inversePrimary),),
                        ),
                    ),
                  ),

                  Divider(
                    color: Colors.black26,
                  ),
        
                  SizedBox(height: 100,)
                ],
              ),
            )
              ),
        
              //hovering book cover
              Positioned(
                top: 180,
                left: 30,
                child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(5),
                color: Colors.white70,
                border: Border.all(
                  color: Colors.white70,
                  width: 5.0
                )
              ),
              child: book.imageURL.isNotEmpty ? Image.network(book.imageURL, width: 120.0, height: 180.0, fit: BoxFit.cover,)
              : Container(width: 70.0, height: 100.0, color: Colors.white70, child: Icon(Icons.book, color: Colors.black54),),
            )
              )
          ],
        ),
      )
    );
  }
}