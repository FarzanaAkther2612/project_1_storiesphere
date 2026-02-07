import 'package:flutter/material.dart';
import 'package:storiesphere/widgets/cards/Bookstoread.dart';
import 'package:storiesphere/widgets/cards/CalenderCard.dart';
import 'package:storiesphere/widgets/cards/Reading_status_card.dart';
import 'package:storiesphere/widgets/cards/bottom_nevbar.dart';
import 'package:storiesphere/widgets/cards/daily_statistics_card.dart';
import 'package:storiesphere/widgets/cards/horizontal_book_list.dart';
import 'package:storiesphere/widgets/cards/wishlistcard.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  int selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/Homepage.png"),
            alignment: Alignment.topCenter,
            fit: BoxFit.cover,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Welcome :)",
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  "What book did you read today?",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 20),
                HorizontalBookList(),
                SizedBox(height: 40),
                ReadingStatusCard(),
                SizedBox(height: 40),
                Bookstoread(),
                SizedBox(height: 24),
                Wishlistcard(),
                SizedBox(height: 30),
                Calendercard(),
                SizedBox(height: 30),
                DailyStatisticsCard(),
                SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: CustomBottomNavBar(
        selectedIndex: selectedIndex,
        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
      ),
    );
  }
}
