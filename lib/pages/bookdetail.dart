
import 'package:flutter/material.dart';
import 'package:numberpicker/numberpicker.dart';
import 'package:storiesphere/model/book_model.dart';
import 'package:storiesphere/services/book_db.dart';

class BookDetailPage extends StatefulWidget {
  final Book book;

  const BookDetailPage({super.key, required this.book});

  @override
  State<BookDetailPage> createState() => BookDetailPageState();
}

class BookDetailPageState extends State<BookDetailPage> {

  final TextEditingController _startDateController = TextEditingController();
  final TextEditingController _endDateController = TextEditingController();
  final TextEditingController _reviewController = TextEditingController();

  double userRating = 0.0;
  String statusSelected = "To Read";
  String typeSelected = "";
  String wishlistSelected = "";
  int pagesRead = 0;
  bool bookExists = false;
  
  List<String> status = [
    "To Read",
    "Reading",
    "Read",
    "Gave up"
  ];

  List<String> types = [
    "Paperbook",
    "Ebook",
    "Audiobook",
  ];
  
  @override
  void dispose() {
    _startDateController.dispose(); 
    _endDateController.dispose();
    _reviewController.dispose();
    super.dispose();
  }

  @override
  void initState() {
  super.initState();
  _startDateController.text = widget.book.startDate ?? "";
  _endDateController.text = widget.book.endDate ?? "";
  userRating = widget.book.userRating;
  statusSelected = widget.book.readingStatus ?? "To Read";
  typeSelected = widget.book.bookType ?? "";
  wishlistSelected = widget.book.wishlisted ? "Yes" : "No";
  pagesRead = widget.book.pagesRead;

  _checkBook();
}

  Future<void> _checkBook() async{
    final allBooks = await BookDatabase().getAllBooks();
    final exists = allBooks.any((g) => g.id == widget.book.id);

    if(mounted){
      setState(() {
        bookExists = exists;
      });
    }
  }

  Future<void> _selectDate(BuildContext context, TextEditingController controller) async{
    final DateTime? picked = await showDatePicker( 
      context: context,
      firstDate: DateTime(2000), 
      lastDate: DateTime(2100),
      );

      if(picked != null){
        setState(() {
            controller.text = picked.toString().split(' ')[0];
        });
      }
  }
  
  void _addBook(){

      showDialog(
        context: context, 
        builder: (context) => StatefulBuilder(
          builder: (context, setState)  => AlertDialog(
            titlePadding: EdgeInsets.zero,
            title: Stack(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16.0, 20.0, 16.0, 0.0),
                  child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    //book cover
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(5),
                        color: Colors.white70,
                        border: Border.all(
                          color: Colors.white70,
                          width: 5.0
                        )
                      ),
                      child: widget.book.imageURL.isNotEmpty ? Image.network(widget.book.imageURL, width: 60.0, height: 80.0, fit: BoxFit.cover,)
                      : Container(width: 60.0, height: 80.0, color: Colors.white70, child: Icon(Icons.book, color: Colors.black54),),
                    ),
                                
                    SizedBox(width: 12.0,),
                                
                    //book name
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(0.0, 10.0, 8.0,0.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.book.name,
                              style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Color(0xFF2E2521),),
                              overflow: TextOverflow.clip,
                              maxLines: 2,
                              ),
                            Row(
                              children: [
                                Icon(Icons.library_books_outlined, size: 20.0, color: Colors.black45,),
                                SizedBox(width: 10.0,),
                                Text("${widget.book.pages} pages",style: Theme.of(context).textTheme.labelSmall)
                              ],
                            )
                          ],
                        ),
                      ),
                    ),
                  ],
                                ),
                ),

              //close popup icon
              Positioned(
                top: 8.0,
                right: 8.0,
                child:               
                  IconButton(
                    padding: EdgeInsets.zero,
                    onPressed: (){
                      setState((){
                        _startDateController.text = widget.book.startDate ?? "";
                        _endDateController.text = widget.book.endDate ?? "";
                        userRating = widget.book.userRating;
                        statusSelected = widget.book.readingStatus ?? "";
                        typeSelected = widget.book.bookType ?? "";
                        wishlistSelected = widget.book.wishlisted ? "Yes" : "No";
                        pagesRead = widget.book.pagesRead;
                      });
                      Navigator.pop(context);

                    }, 
                    icon: Icon(Icons.close, size: 20.0,)
                    ),
              )
              ]
            ),
            elevation: 5.0,
            shadowColor: Colors.black54,
            content: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Status",
                    style: Theme.of(context).textTheme.labelMedium,
                  ),

                  //status chips
                  Wrap(
                    spacing: 6.0,
                    children: List.generate(
                      status.length, 
                      (index) => FilterChip(
                        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(30.0), side: BorderSide(width: 0)),
                        label: Text(
                          status[index],
                          style: Theme.of(context).textTheme.labelSmall?.copyWith(color: Colors.black),
                          ),
                        onSelected: (bool value) => setState((){
                          if(value){
                            statusSelected = status[index];
                            if(statusSelected == "Read"){pagesRead = widget.book.pages;}
                            if(statusSelected != "Read"){pagesRead = 0;}
                          }
                          else{
                            statusSelected = "";
                          }
                        }),
                        selected: statusSelected == status[index],
                        selectedColor: Theme.of(context).colorScheme.primary.withValues(alpha: 0.85),
                        showCheckmark: false,
                         )
                      ),
                  ),
                  SizedBox(height: 10.0,),

                  Text(
                    "Do you want to add to wishlist?",
                    style: Theme.of(context).textTheme.labelMedium,
                  ),
              
                  //wishlist yes/no
                  Wrap(
                    spacing: 6.0,
                    children: [
                      FilterChip(
                      backgroundColor: Theme.of(context).colorScheme.inversePrimary,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(30.0), side: BorderSide(width: 0)),
                      label: Text("Yes", style: Theme.of(context).textTheme.labelSmall?.copyWith(color: Colors.black),), 
                      onSelected: (bool value){
                        setState(() {
                          if(value){
                          wishlistSelected = "Yes";
                        }
                        else{
                          wishlistSelected ="";
                        }
                        },);
                      },
                      selected: wishlistSelected == "Yes",
                      selectedColor: Theme.of(context).colorScheme.primary.withValues(alpha: 0.85),
                      ),
              
                      FilterChip(
                      backgroundColor: Theme.of(context).colorScheme.inversePrimary,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(30.0), side: BorderSide(width: 0)),
                      label: Text("No", style: Theme.of(context).textTheme.labelSmall?.copyWith(color: Colors.black),), 
                      onSelected: (bool value){
                        setState(() {
                          if(value){
                          wishlistSelected = "No";
                        }
                        else{
                          wishlistSelected ="";
                        }
                        },);
                      },
                      selected: wishlistSelected == "No",
                      selectedColor: Theme.of(context).colorScheme.primary.withValues(alpha: 0.85),
                      ),
                ]
                  ),
              
                  SizedBox(height: 16.0,),

                  Text(
                    "Date",
                    style: Theme.of(context).textTheme.labelMedium,
                  ),

                  //read start date
                  TextField(
                    controller: _startDateController,
                    readOnly: true,
                    decoration: InputDecoration(
                      label: Text(
                        "Read start date",
                        style: Theme.of(context).textTheme.labelSmall,
                      )
                    ),
                    onTap: () => _selectDate(context, _startDateController),
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(color: Colors.black)
                  ),
              
                  //read end date
                  TextField(
                    controller: _endDateController,
                    readOnly: true,
                    decoration: InputDecoration(
                      label: Text(
                        "Read end date",
                        style: Theme.of(context).textTheme.labelSmall,
                      )
                    ),
                    onTap: () => _selectDate(context, _endDateController),
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(color: Colors.black)
                  ),
              
                  SizedBox(height: 20.0,),
                  Text(
                    "What type of book do you read?",
                    style: Theme.of(context).textTheme.labelMedium,
                  ),
              
                  //bookType chips
                  Wrap(
                    spacing: 6.0,
                    children: List.generate(
                      types.length, 
                      (index) => FilterChip(
                        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(30.0), side: BorderSide(width: 0)),
                        label: Text(
                          types[index],
                          style: Theme.of(context).textTheme.labelSmall?.copyWith(color: Colors.black),
                          ),
                        onSelected: (bool value) => setState((){
                          if(value){
                            typeSelected = types[index];
                          }
                          else{
                            typeSelected = "";
                          }
                        }),
                        selected: typeSelected == types[index],
                        selectedColor: Theme.of(context).colorScheme.primary.withValues(alpha: 0.85),
                        showCheckmark: false,
                         )
                      ),
                  ),

                  SizedBox(height: 16.0,),

                  Text(
                    "Pages read",
                    style: Theme.of(context).textTheme.labelMedium,
                  ),

                  SizedBox(height: 16.0,),

                  //rate
                  NumberPicker(
                    axis: Axis.horizontal,
                    minValue: 0, 
                    maxValue: widget.book.pages, 
                    value: pagesRead, 
                    onChanged: (value){
                      setState((){
                        pagesRead = value;
                        if(pagesRead == widget.book.pages){statusSelected = "Read";}
                      });
                    }
                    ),

                  SizedBox(height: 16.0,),

                  Text(
                    "Rate the book",
                    style: Theme.of(context).textTheme.labelMedium,
                  ),

                  SizedBox(height: 16.0,),

                  //rate
                  Slider(
                    inactiveColor: Colors.grey,
                    value: userRating, 
                    onChanged: (newRating){
                      setState((){
                        userRating = newRating;
                      });
                    },
                    min: 0.0,
                    max: 5.0,
                    divisions: 10,
                    label: "$userRating",
                    )
                ],
              ),
            ),
            actions: [
              TextButton(
              onPressed: () async{

                widget.book.readingStatus = statusSelected;
                widget.book.bookType = typeSelected;
                widget.book.wishlisted = (wishlistSelected == "Yes");
                widget.book.userRating = userRating;
                widget.book.startDate = _startDateController.text.isEmpty ? null : _startDateController.text;
                widget.book.endDate = _endDateController.text.isEmpty ? null : _endDateController.text;
                widget.book.pagesRead = pagesRead;

                if(statusSelected == "Read"){
                  widget.book.pagesRead = widget.book.pages;
                  widget.book.progress = 1.0; 
                }

                await BookDatabase().addBook(widget.book);

                if(mounted){
                  Navigator.pop(context);
                }
              },
              style: TextButton.styleFrom(
                  backgroundColor: Theme.of(context).colorScheme.primaryContainer,
                  side: BorderSide(color: Theme.of(context).colorScheme.secondaryContainer),
                  fixedSize: Size(double.maxFinite, double.infinity),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(14)),
              ),
              child: Text(
                bookExists ? "Update shelf" : "Add to shelf",
                 style: Theme.of(context).textTheme.labelSmall?.copyWith(color: Color(0xFFD3D0E5)),)
              )
            ],
          )
        )
        );
  }

  void _postReview() async{
    if(_reviewController.text.trim().isNotEmpty){
      setState(() {
        widget.book.reviews.add(_reviewController.text.trim());
      });

      _reviewController.clear();

      await BookDatabase().updateBookFields(widget.book.id, {'reviews': widget.book.reviews});
    }
  }

  @override
  Widget build(BuildContext context) {
    final book = widget.book;

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.tertiary,

      floatingActionButton: 
      FloatingActionButton(
        shape: CircleBorder(),
        backgroundColor: Theme.of(context).colorScheme.secondaryContainer,
        onPressed: _addBook,
        child: Icon(bookExists ? Icons.edit : Icons.add, color: Theme.of(context).colorScheme.inversePrimary,), //add icon if book not in library, else edit icon
        ),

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

                        //book name and other details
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

                  SizedBox(height: 8.0,),
                  Divider(
                    indent: 20.0,
                    endIndent: 20.0,
                    color: Colors.black26,
                  ),
        
                  //Description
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
                  SizedBox(height: 8.0,),

                  //Reviews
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
                  

                  Padding(
                    padding: const EdgeInsets.all(14.0),
                    child: TextField(
                      controller: _reviewController,
                      decoration: InputDecoration(
                        hint: Text("Leave a review...", style: Theme.of(context).textTheme.labelSmall,),
                        filled: true,
                        fillColor: Theme.of(context).colorScheme.secondary.withValues(alpha: 0.9),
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

                  Padding(
                    padding: const EdgeInsets.only(right: 20),
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        style: TextButton.styleFrom(
                          backgroundColor: Theme.of(context).colorScheme.primaryContainer,
                        ),
                        onPressed: _postReview, 
                        child: Text("Post", style: TextStyle(color: Theme.of(context).colorScheme.inversePrimary),),
                        ),
                    ),
                  ),

                  Divider(
                    color: Colors.black26,
                  ),
        
                  ListView.builder(
                    padding: EdgeInsets.all(0),
                    shrinkWrap: true,
                    itemCount: widget.book.reviews.length,
                    itemBuilder: (context, index){
                      final review = widget.book.reviews.reversed.toList()[index];

                      return Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Container(
                          padding: EdgeInsets.all(16.0),
                          decoration: BoxDecoration(
                            color: Theme.of(context).colorScheme.secondary.withValues(alpha: 0.9),
                            border: BoxBorder.all(
                              width: 1.5,
                              color: Colors.black45,
                              style: BorderStyle.solid
                            ),
                            borderRadius: BorderRadius.circular(25)
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  CircleAvatar(
                                    radius: 12,
                                    child: Icon(Icons.person),
                                  ),
                                  SizedBox(width: 10,),
                                  Text("username here", style: Theme.of(context).textTheme.labelSmall,),

                                  SizedBox(width: 100,),

                                  Text(
                                        "${book.userRating}",
                                        style: Theme.of(context).textTheme.labelSmall,
                                      ),
                                      SizedBox(width: 4.0,),
                                      Icon(Icons.star, color: const Color.fromARGB(162, 255, 193, 7), size: 18,)
                                  
                                ],
                              ),
                        
                              SizedBox(height: 20,),
                        
                              Text(
                                review,
                                style: Theme.of(context).textTheme.labelMedium,
                              ),
                            ],
                          ),
                        ),
                      );
                    }
                    ),

                    SizedBox(height: 50,)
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
              : Container(width: 120.0, height: 180.0, color: Colors.white70, child: Icon(Icons.book, color: Colors.black54),),
            )
              )
          ],
        ),
      )
    );
  }
}