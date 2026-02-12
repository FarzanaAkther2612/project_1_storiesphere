import 'package:flutter/material.dart';

class GenereFilterChip extends StatefulWidget {
  const GenereFilterChip({super.key});

  @override
  State<GenereFilterChip> createState() => _GenereFilterChipState();
}

class _GenereFilterChipState extends State<GenereFilterChip> {

  final List<String> genreChips = [
    "Adventure",
    "Horror",
    "Mystery",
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
    "assets/genre/mystery.png",      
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

  Set<String> selectedChips = {};

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8.0,
      children: 
        List.generate(
          genreChips.length, 
          (index) => FilterChip(
          backgroundColor: Theme.of(context).colorScheme.secondary,
          shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(30), side: BorderSide(color: Theme.of(context).colorScheme.primaryContainer)),
          label: Text(
            genreChips[index],
            style: Theme.of(context).textTheme.labelMedium?.copyWith(color: selectedChips.contains(genreChips[index]) ? Colors.white60 : Colors.black54),
          ), 
          avatar: Image.asset(genreAvatar[index]),
          onSelected: (bool value){
              setState(() {
                if(value){
                  selectedChips.add(genreChips[index]);
                }
                else{
                  selectedChips.remove(genreChips[index]);
                }
              });
          },
          selected: selectedChips.contains(genreChips[index]),
          selectedColor: Theme.of(context).colorScheme.primaryContainer.withValues(alpha: 0.85),
          showCheckmark: false,
          )
        )
    );
  }
}