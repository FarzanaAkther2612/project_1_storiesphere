import 'package:flutter/material.dart';

class SearchresultTile extends StatelessWidget {

  final String bookName;
  final String authorName;
  final String bookCover;

  const SearchresultTile({super.key, required this.bookName, required this.authorName, required this.bookCover});

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Padding(
        padding: EdgeInsetsGeometry.all(16),
        child: Container(
          width: double.infinity,
          height: 110.0,
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white60,
            borderRadius: BorderRadius.circular(15)
          ),
          child: Row(
            children: [
              SizedBox(width: 70.0,),

              Expanded(
              child: Padding(
                padding: EdgeInsets.only(left: 20),
                child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            bookName, 
                            style: Theme.of(context).textTheme.titleMedium,
                            overflow: TextOverflow.ellipsis,
                            maxLines: 2,
                            ),
                          Text(
                            authorName, 
                            style: Theme.of(context).textTheme.labelSmall,
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                            ),
                        ],
                      ),
              ),
            ),
            ]
          ),
        ),
        ),

        Positioned(
          top: -5,
          left: 28,
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(5),
              color: Colors.white70,
              border: Border.all(
                color: Colors.white70,
                width: 5.0
              )
            ),
            child: bookCover.isNotEmpty ? Image.network(bookCover, width: 70.0, height: 100.0, fit: BoxFit.cover,)
            : Container(width: 70.0, height: 100.0, color: Colors.white70, child: Icon(Icons.book, color: Colors.black54),),
          ),
        )
      ]
    );
  }
}