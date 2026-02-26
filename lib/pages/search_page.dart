
import 'package:flutter/material.dart';
import 'package:storiesphere/components/filter.dart';
import 'package:storiesphere/components/searchresult_tile.dart';
import 'package:storiesphere/model/book_model.dart';
import 'package:storiesphere/pages/bookdetail.dart';
import 'package:storiesphere/pages/overlay.dart';
import 'package:storiesphere/services/book_service.dart';
import 'package:storiesphere/model/book_model.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  List <Book> _bookshelf = [];
  final BookService _bookService = BookService();
  final TextEditingController _searchController = TextEditingController();

  final List<String> genreChips = [
    "Adventure",
    "Horror",
    "Humor",
    "Young Adult",
    "Science Fiction",
    "Crime",
    "Classics",
    "Romance",
    "Fantasy",
    "Fairy Tales",
    "Historical Fiction",
    "Poetry",
    "Short Story",
    "Literary",
    "Thriller"
  ];

  final List<String> genreAvatar = [
    "assets/genre/adventurer.png",   
    "assets/genre/ghost.png",        
    "assets/genre/humor.png",      
    "assets/genre/yg.png",           
    "assets/genre/science.png",      
    "assets/genre/crime-scene.png",  
    "assets/genre/classics.png",     
    "assets/genre/romance.png",   
    "assets/genre/fantasy.png",     
    "assets/genre/fairy.png",      
    "assets/genre/Historical.png",   
    "assets/genre/poetry.png",     
    "assets/genre/shortstory.png",  
    "assets/genre/literary.png",   
    "assets/genre/thriller.png",
  ];

  String _selectedChips = "";

  List<Book> _searchResults = [];
  bool _isLoading = false;
  String selectedFilter = "";

  @override
  void dispose() {
    _searchController.dispose(); 
    super.dispose();
  }

  void _searchBooks(String searchWord) async{
    if (searchWord.isEmpty && selectedFilter.isEmpty && _selectedChips.isEmpty){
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
        String finalQuery = searchWord.isEmpty 
        ? _selectedChips.isNotEmpty
          ? 'subject:"${_selectedChips.toLowerCase()}"' : "subject:fiction"
        : searchWord;

      var results = await _bookService.getBooks(finalQuery, orderSort: selectedFilter);



      if(selectedFilter == "Top Ranked"){
        results.sort((a,b) => b.rating.compareTo(a.rating));
      }
      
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

  void _sortBy(){
    selectedFilter = "";
      showDialog(context: context, 
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          scrollable: false,
            title: Text(
              'Sort By',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(color: Color(0xFF2E2521),),
              ),
            backgroundColor: Theme.of(context).colorScheme.primary,
            elevation: 5.0,
            shadowColor: Colors.black54,
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ListTile(
                  title: Text("New Releases", style: Theme.of(context).textTheme.labelMedium?.copyWith(color:Color(0xFF2E2521)),),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(14)),
                  selected: selectedFilter == "New Releases",
                  onTap: (){
                    setState(() {
                      selectedFilter = "New Releases";
                    });
                  },
                  selectedTileColor: Theme.of(context).colorScheme.primaryContainer.withValues(alpha: 0.8),
                ),
                ListTile(
                  title: Text("Most Popular", style: Theme.of(context).textTheme.labelMedium?.copyWith(color:Color(0xFF2E2521)),),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(14)),
                  selected: selectedFilter == "Most Popular",
                  onTap: (){
                    setState(() {
                      selectedFilter = "Most Popular";
                    });
                  },
                  selectedTileColor: Theme.of(context).colorScheme.primaryContainer.withValues(alpha: 0.8),
                ),
                ListTile(
                  title: Text("Top Ranked", style: Theme.of(context).textTheme.labelMedium?.copyWith(color:Color(0xFF2E2521)),),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(14)),
                  selected: selectedFilter == "Top Ranked",
                  onTap: (){
                    setState(() {
                      selectedFilter = "Top Ranked";
                    });
                  },
                  selectedTileColor: Theme.of(context).colorScheme.primaryContainer.withValues(alpha: 0.8),
                ),
              ],
            ),
          actions: [
            Center(
              child: TextButton(
                onPressed: (){
                  Navigator.pop(context);

                  _searchBooks(_searchController.text);
                }, 
                style: TextButton.styleFrom(
                  backgroundColor: Theme.of(context).colorScheme.secondaryContainer,
                  fixedSize: Size(double.maxFinite, double.infinity),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(14))
                ),
                child: Text("Apply", style: Theme.of(context).textTheme.labelMedium?.copyWith(color: Color(0xFF9992BF)),)
                ),
            )
          ],
        ),
      )
      );
  }

  void _genreFilter(){
    String tempSelected = _selectedChips;

    showDialog(context: context, 
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogueState) => AlertDialog(
          scrollable: true,
          title: Text(
              'Filter By Genre',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(color: Color(0xFF2E2521),),
              ),
          backgroundColor: Theme.of(context).colorScheme.primary,
          elevation: 5.0,
          shadowColor: Colors.black54,
          content: SizedBox(
            width: 250,
            child: Wrap(
                spacing: 8.0,
                children: 
                  List.generate(
                    genreChips.length, 
                    (index) => FilterChip(
                    backgroundColor: Theme.of(context).colorScheme.secondary,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(30), side: BorderSide(color: Theme.of(context).colorScheme.primaryContainer)),
                    label: Text(
                      genreChips[index],
                      style: Theme.of(context).textTheme.labelMedium?.copyWith(color: tempSelected == (genreChips[index]) ? Colors.white60 : Colors.black54),
                    ), 
                    avatar: Image.asset(genreAvatar[index],
                    errorBuilder: (BuildContext context, Object error, StackTrace? stackTrace){
                      return Text('Oops');
                    },),
                    onSelected: (bool value){
                        setDialogueState(() {
                          if(value){
                            tempSelected = genreChips[index];
                          }
                          else{
                            tempSelected = "";
                          }
                        });
                    },
                    selected: tempSelected == (genreChips[index]),
                    selectedColor: Theme.of(context).colorScheme.primaryContainer.withValues(alpha: 0.85),
                    showCheckmark: false,
                    )
                  )
              ),
          ),
          actions: [
            Row(
              children: [
                Expanded(
                  child: TextButton(
                onPressed: (){
                  setState((){
                    tempSelected = "";
                    _selectedChips = "";
                  }
                  );
                  Navigator.pop(context);
                }, 
                style: TextButton.styleFrom(
                  backgroundColor: Theme.of(context).colorScheme.primaryContainer,
                  side: BorderSide(color: Theme.of(context).colorScheme.secondaryContainer),
                  
                  shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(14))
                ),
                child: Text("Reset", style: Theme.of(context).textTheme.labelMedium?.copyWith(color: Color(0xFFD3D0E5)),)
                ),
                  ),
                  SizedBox(width: 8.0,),
                  Expanded(
                  child: TextButton(
                onPressed: (){
                  setState(() {
                      _selectedChips = tempSelected;
                    });
                    Navigator.pop(context);
                    _searchBooks(_searchController.text);
                }, 
                style: TextButton.styleFrom(
                  backgroundColor: Theme.of(context).colorScheme.secondaryContainer,
                  
                  shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(14))
                ),
                child: Text("Apply", style: Theme.of(context).textTheme.labelMedium?.copyWith(color: Color(0xFFD3D0E5)),)
                ),
                  )
              ],
            )
          ],
        )
        )
      );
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

            Text("Search a Book!", style: TextStyle(color: Theme.of(context).colorScheme.secondaryContainer),),
            ]
          ),

          SizedBox(
            height: 35.0,
          ),

          Padding(
            padding: EdgeInsets.symmetric(horizontal: 18.0),
            child: Row(
              children: [
                Expanded(
                  child: SearchBar(
                  leading: Icon(Icons.search_rounded, color: Colors.black54,),
                  hintText: "Enter a book title...",
                  hintStyle: WidgetStatePropertyAll(Theme.of(context).textTheme.labelSmall),
                  backgroundColor: WidgetStatePropertyAll(const Color.fromARGB(200, 255, 255, 255)),
                  elevation: WidgetStatePropertyAll(5),
                  shadowColor: WidgetStatePropertyAll(Colors.black45),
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

              SizedBox(width: 6.0,),

              SearchFilter(onPressed: _sortBy,iconName: Icons.filter_list),

              SizedBox(width: 6.0,),

              SearchFilter(onPressed: _genreFilter,iconName: Icons.filter_vintage)

            ]
            ),
          ),

          Expanded(
            child: _isLoading ? Center(child: CircularProgressIndicator(),)
            : _searchResults.isEmpty 
            ? Center( child: Text((_searchController.text.isEmpty && selectedFilter.isEmpty && _selectedChips.isEmpty) ? "Start typing to search" : "No books found", 
                      style: Theme.of(context).textTheme.labelSmall,),) 
            : ListView.builder(
              itemCount: _searchResults.length,
              itemBuilder: (context, index){
                final book = _searchResults[index];
                return GestureDetector(
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => BookDetailPage(book: book,))),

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