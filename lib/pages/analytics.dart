import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AnalyticsPage extends StatefulWidget {
  const AnalyticsPage({super.key});

  @override
  State<AnalyticsPage> createState() => _AnalyticsPageState();
}

class _AnalyticsPageState extends State<AnalyticsPage> {

  String? selectedBookStat = "Read";
  String? selectedYear = "2026";
  String? selectedMonth = "Month";

  List<String> months = [
    "January",
    "February",
    "March",
    "April",
    "May",
    "June",
    "July",
    "August",
    "September",
    "October",
    "November",
    "December",
  ];

  List<PieChartSectionData> pageSecitons(){
    List<Color> sectionColors = [
      Color(0xFF715F93),
      Color(0xFF5A93BE),
      Color(0xFFC6CC88),
    ];
    return List.generate(3, (index){
      double value = (index + 3)*10;

      return PieChartSectionData(
        titlePositionPercentageOffset: 0.98,
        titleStyle: GoogleFonts.hind(
          fontSize: 18.0,
          fontWeight: FontWeight.w600,
          color: Colors.black,
        ),
        title: '${value.toInt()}%',
        value: value,
        color: sectionColors[index],
        radius: 100
        );
    }
    );
  }

  List<PieChartSectionData> fnfSections(){
    List<Color> sectionColors = [
      Color(0xFFDB828F),
      Color(0xFF9C8CB9),
    ];

    List<String> fnf = [
      "non-fiction",
      "fiction",
    ];
    return List.generate(2, (index){
      double value = (index + 2)*10;

      return PieChartSectionData(
        titlePositionPercentageOffset: 0.98,
        titleStyle: GoogleFonts.hind(
          fontSize: 16.0,
          fontWeight: FontWeight.w600,
          color: Colors.black,
        ),
        title: '${value.toInt()}%\n(${fnf[index]})',
        value: value,
        color: sectionColors[index],
        radius: 100
        );
    }
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          SizedBox(height: 60.0,),

          //back arrow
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
                Navigator.pop(context); 
               },
               icon: Icon(
                Icons.arrow_back_rounded,
                color: Colors.white60,
                size: 35.0,
                ),
                )
            ),

            SizedBox(width: 50.0,),

            Text("Reading Stats", style: TextStyle(color: Theme.of(context).colorScheme.secondaryContainer),),
            ]
          ),


          SizedBox(height: 16.0,),
          
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Padding(
                padding: const EdgeInsets.all(10.0),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30.0),
                    border: Border.all(
                      color: Theme.of(context).colorScheme.primaryContainer,
                      width: 1.0,
                      style: BorderStyle.solid
                    )
                  ),

                  //viewing stats for
                  child: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Column(
                      children: [
                        Text(
                          "Viewing stats for",
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                
                        SizedBox(height: 14.0,),
                
                        //read books
                        DropdownMenu(
                          initialSelection: selectedBookStat,
                          textStyle: Theme.of(context).textTheme.labelSmall,
                          enableSearch: false,
                          hintText: "Read Books",
                          inputDecorationTheme: InputDecorationTheme(
                            contentPadding: EdgeInsets.only(left: 16),
                            isCollapsed: true,
                            hintStyle: Theme.of(context).textTheme.labelSmall,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15.0), 
                              borderSide: BorderSide(
                                color: Theme.of(context).colorScheme.primaryContainer.withValues(alpha: 0.8),
                                width: 1.2,
                                style: BorderStyle.solid
                                )),
                          ),
                          dropdownMenuEntries: <DropdownMenuEntry<String>>[
                            DropdownMenuEntry(value: "Read", style: ButtonStyle(textStyle: WidgetStatePropertyAll(Theme.of(context).textTheme.labelSmall)), label: "Read Books",),
                            DropdownMenuEntry(value: "To Read", label: "To-Read Pile"),
                            DropdownMenuEntry(value: "Gave up", label: "DNF"),
                          ]
                          ),
                
                        SizedBox(height: 10.0,),
                
                        Row(
                          children: [
                
                            //year selectin menu
                            Expanded(
                              
                              child: 
                                  DropdownMenu(
                                    expandedInsets: EdgeInsets.zero,
                                    initialSelection: selectedYear,
                                      textStyle: Theme.of(context).textTheme.labelSmall,
                                      enableSearch: false,
                                      hintText: "2026",
                                      inputDecorationTheme: InputDecorationTheme(
                                        contentPadding: EdgeInsets.only(left: 16),
                                        isCollapsed: true,
                                        hintStyle: Theme.of(context).textTheme.labelSmall,
                                        border: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(15.0), 
                                          borderSide: BorderSide(
                                            color: Theme.of(context).colorScheme.primaryContainer.withValues(alpha: 0.8),
                                            width: 1.2,
                                            style: BorderStyle.solid
                                            )),
                                      ),
                                      dropdownMenuEntries: <DropdownMenuEntry<String>>[
                                        DropdownMenuEntry(value: "All-time", label: "All-time",),
                                        ...List.generate((2026-2018+1), (index) {
                                          int year = 2026 - index;
                                          return DropdownMenuEntry(
                                            value: year.toString(),
                                            label: year.toString(),
                                          );
                                        }),
                                      ],
                                       
                                    ),
                              ),
              
                              SizedBox(width: 4,),

                              //month selection menu
                              Expanded(
                              child: 
                                  DropdownMenu(
                                    expandedInsets: EdgeInsets.zero,
                                    initialSelection: selectedMonth,
                                      textStyle: Theme.of(context).textTheme.labelSmall,
                                      enableSearch: false,
                                      hintText: "Month",
                                      inputDecorationTheme: InputDecorationTheme(
                                        contentPadding: EdgeInsets.only(left: 16),
                                        isCollapsed: true,
                                        hintStyle: Theme.of(context).textTheme.labelSmall,
                                        border: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(15.0), 
                                          borderSide: BorderSide(
                                            color: Theme.of(context).colorScheme.primaryContainer.withValues(alpha: 0.8),
                                            width: 1.2,
                                            style: BorderStyle.solid
                                            )),
                                      ),
                                      dropdownMenuEntries: <DropdownMenuEntry<String>>[
                                        DropdownMenuEntry(value: "Month", label: "Month",),
                                        
                                        for(String month in months)
                                          DropdownMenuEntry(value: month, label: month)
                                      ]
                                    ),
                              )
                          ],
                        ),

                        SizedBox(height: 14,)
                      ],
                    ),
                  ),
                ),
              ),
              
              
              //charts
              Padding(
                padding: const EdgeInsets.all(10.0),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30.0),
                    border: Border.all(
                      color: Theme.of(context).colorScheme.primaryContainer,
                      width: 1.0,
                      style: BorderStyle.solid
                    )
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Column(
                      children: [
                        Text(
                          "Read",
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        
                        Text(
                          "total books, total pages",
                          style: Theme.of(context).textTheme.labelSmall,
                        ),
              
                        Divider(
                          indent: 10.0,
                          endIndent: 10.0,
                          color: Colors.black26,
                        ),

                        SizedBox(height: 10,),

                        Text(
                          "Page Number",
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
              
                        SizedBox(
                          height: 260,
                          child: PieChart(PieChartData(
                            sectionsSpace: 0,
                            centerSpaceRadius: 0,
                            sections: pageSecitons()
                          )),
                        ),

                        //legends
                        Wrap(
                          children: [
                            Chip(
                              side: BorderSide.none,
                              avatar: Icon(Icons.circle, color: Color(0xFF715F93),),
                              label: Text(
                                "<300 pages",
                                style: Theme.of(context).textTheme.labelLarge,
                              )
                              ),
                            Chip(
                              side: BorderSide.none,
                              avatar: Icon(Icons.circle, color: Color(0xFF5A93BE),),
                              label: Text(
                                "300-400 pages",
                                style: Theme.of(context).textTheme.labelLarge,
                              )
                              ),
                            Chip(
                              side: BorderSide.none,
                              avatar: Icon(Icons.circle, color: Color(0xFFC6CC88),),
                              label: Text(
                                "500+ pages",
                                style: Theme.of(context).textTheme.labelLarge,
                              )
                              ),
                          ],
                        ),

                        Divider(
                          indent: 10.0,
                          endIndent: 10.0,
                          color: Colors.black26,
                        ),
                        
                        SizedBox(height: 10,),

                        Text(
                          "Fiction/Non-fiction",
                          style: Theme.of(context).textTheme.titleMedium,
                        ),

                        SizedBox(
                          height: 260,
                          child: PieChart(PieChartData(
                            sectionsSpace: 0,
                            centerSpaceRadius: 0,
                            sections: fnfSections(),
                          )),
                        ),

                        Divider(
                          indent: 10.0,
                          endIndent: 10.0,
                          color: Colors.black26,
                        ),
                        
                        SizedBox(height: 10,),

                        Text(
                          "Genre",
                          style: Theme.of(context).textTheme.titleMedium,
                        ),

                        
                      ],
                    ),
                  ),
                ),
              )
                ],
              ),
            ),
          )
        ],
      )
    );
  }
}