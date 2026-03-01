import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:storiesphere/pages/edit_profile.dart';
import 'package:storiesphere/pages/loginpage.dart';
import 'package:storiesphere/services/auth_service.dart';
import 'package:storiesphere/theme/text_theme.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final AuthService _authService = AuthService();
  Map<String, dynamic>? userData;

  @override
  void initState() {
    super.initState();
    _loadUser();
  }

  Future<void> _loadUser() async {
    final currentUser = Supabase.instance.client.auth.currentUser;
    if(currentUser == null) return;
    
    final fullName = currentUser.userMetadata?['name'] ?? '';

    final profileData = await _authService.getUserProfile();
    final bio = profileData?['bio'] ?? '';

    setState(() {
      userData = {
        'username': fullName,
        'email' : currentUser?.email ?? '',
        'bio' : bio,
      };
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.tertiary,
      body: Column(
        children: [
          Container(
            height: 150,
            color: Theme.of(context).colorScheme.tertiary,
            child: Row(
              children: [
                IconButton(
                  onPressed: () async {
                   final updatedData = await Navigator.push(context,
                      MaterialPageRoute(
                        builder: (context) => EditProfilePage(
                          
                        ),
                      ),
                    );
                    if(updatedData != null){
                      setState(() {
                      userData ??= {};
                      userData!['username'] = updatedData['username'];
                      userData!['bio'] = updatedData['bio'];
                    });
                    }
                  },
                  icon: Icon(Icons.edit, color: Color(0xB32E2521), size: 26),
                ),
                Expanded(
                  child: Center(
                    child: Text(
                      "Profile",
                      style: GoogleFonts.nunitoSans(
                        fontSize: 34,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF2E2521),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(right: 16),
                  child: CircleAvatar(
                    radius: 26,
                    backgroundColor: Colors.white,
                    child: Icon(
                      Icons.person,
                      color: Color(0xB32E2521),
                      size: 26,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Container(
              padding: EdgeInsets.all(20),
              width: double.infinity,
              decoration: BoxDecoration(
                color: Color(0x809992BF),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(70),
                  topRight: Radius.circular(70),
                ),
              ),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Text(userData?['username'] ?? 'username',
                      style: GoogleFonts.nunitoSans(
                        fontSize: 34,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF2E2521).withOpacity(0.9),
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(
                      userData?['email']??'email@example.com',
                      style: GoogleFonts.hind(
                        fontSize: 20,
                        color: Color(0xB32E2521),
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(userData?['bio'] ?? 'your bio appears here',
                    style: GoogleFonts.hind(
                      fontSize: 18,
                      color: Color(0xFF2E2521).withOpacity(0.6)
                    ),),

                    SizedBox(height: 8),

                    StreamBuilder(
                      stream: Supabase.instance.client
                             .from('books')
                             .stream(primaryKey: ['id'])
                             .eq('user_id', Supabase.instance.client.auth.currentUser!.id),
                      builder: (context, snapshot) {
                        
                        if(!snapshot.hasData){
                          return CircularProgressIndicator();
                        }

                        final books = snapshot.data!;
                        final totalBooks = books.length;
                        final readingBooks = books.where((book) => book['reading_status'] == 'Reading').length;

                        return Container(
                          margin: EdgeInsets.all(20),
                          width: 340,
                          height: 80,
                          decoration: BoxDecoration(
                            color: Color(0x809992BF),
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Text(
                                      totalBooks.toString(),
                                      style: GoogleFonts.hind(
                                        fontSize: 30,
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xFF2E2521),
                                      ),
                                    ),
                                    Text(
                                      "BOOKS",
                                      style: GoogleFonts.hind(
                                        fontSize: 20,
                                        color: Color(0xFF2E2521),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                        
                              //vertical divider//
                              Container(
                                height: 60,
                                width: 1,
                                color: Colors.grey[700],
                              ),
                        
                              Expanded(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Text(
                                      readingBooks.toString(),
                                      style: GoogleFonts.hind(
                                        fontSize: 30,
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xFF2E2521),
                                      ),
                                    ),
                                    Text(
                                      "READING",
                                      style: GoogleFonts.hind(
                                        fontSize: 20,
                                        color: Color(0xFF2E2521),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      }
                    ),

                    Container(
                      margin: EdgeInsets.symmetric(horizontal: 20),
                      padding: EdgeInsets.all(16),
                      width: 360,
                      height: 120,
                      decoration: BoxDecoration(
                        color: Color(0x809992BF),
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Row(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Text(
                                "LAST WEEK",
                                style: GoogleFonts.hind(
                                  fontSize: 20,
                                  color: Color(0xFF2E2521),
                                ),
                              ),
                              Text(
                                "5 hours",
                                style: GoogleFonts.hind(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF2E2521),
                                ),
                              ),
                            ],
                          ),
                          Spacer(),
                          Icon(
                            Icons.bar_chart,
                            size: 100,
                            color: Color(0xB32E2521),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 8),

                    Column(
                      children: [
                        Container(
                          margin: EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 12,
                          ),
                          width: 360,
                          height: 300,
                          decoration: BoxDecoration(
                            color: Color(0x809992BF),
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                              Column(
                                    children: [
                                      SizedBox(height: 12),
                                      _menuItem(Icons.privacy_tip, "Privacy Policy"),
                                      _menuItem(Icons.description, "Terms & Conditions"),
                                      _menuItem(Icons.help_outlined, "How to Use"),
                                    ],
                              ),
                                Container(
                                  margin: EdgeInsets.fromLTRB(16, 8, 16, 16),
                                  height: 50,
                                  width: 280,
                                  decoration: BoxDecoration(
                                    color: Color(0x809992BF),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: InkWell(
                                    borderRadius: BorderRadius.circular(20),
                                    onTap: () async {
                                      await _authService.signOut();
                                      Navigator.pushReplacement(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => Loginpage(),
                                        ),
                                      );
                                    },
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Icon(
                                          Icons.logout,
                                          color: Color(0xB32E2521),
                                        ),
                                        Text(
                                          "Log out",
                                          style: GoogleFonts.hind(
                                            fontSize: 20,
                                            fontWeight: FontWeight.w500,
                                            color: Colors.redAccent,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

Widget _menuItem(IconData icon, String title) {
  return Column(
    children: [
      ListTile(
        leading: Icon(icon, size: 30, color: Color(0xB32E2521)),
        title: Text(
          title,
          style: GoogleFonts.hind(fontSize: 22, color: Color(0xB32E2521)),
        ),
        trailing: Icon(
          Icons.arrow_forward_ios,
          size: 20,
          color: Color(0xB32E2521),
        ),
      ),
      Divider(
        height: 1,
        color: Colors.grey[700],
        thickness: 1,
        indent: 55,
        endIndent: 20,
      ),
    ],
  );
}
