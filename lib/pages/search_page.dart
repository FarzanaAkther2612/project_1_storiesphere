import 'package:flutter/material.dart';
import 'package:storiesphere/pages/overlay.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 60.0,
          ),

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
              Navigator.push(context, MaterialPageRoute(builder: (context) => PagesOverlay()));
             },
             icon: Icon(
              Icons.arrow_back_rounded,
              color: Colors.white60,
              size: 35.0,
              ),
              )
          ),

          SizedBox(
            height: 35.0,
          ),

          Padding(
            padding: EdgeInsetsGeometry.symmetric(horizontal: 18.0),
            child: SearchBar(
              leading: Icon(Icons.search_rounded, color: Colors.black54,),
              hintText: "Enter a book title...",
              hintStyle: WidgetStatePropertyAll(Theme.of(context).textTheme.labelSmall),
              backgroundColor: WidgetStatePropertyAll(Colors.white.withValues(alpha: 0.85)),
              elevation: WidgetStatePropertyAll(3),
              padding: WidgetStatePropertyAll(EdgeInsets.symmetric(horizontal: 20.0)),
            ),
          ),
        ],
      ),
    );
  }
}