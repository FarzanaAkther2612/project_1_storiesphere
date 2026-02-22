import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
class EditProfilePage extends StatefulWidget {
  const EditProfilePage({super.key});

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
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
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
              IconButton(onPressed: () => Navigator.pop(context),
              icon: Icon(Icons.arrow_back,
              color: Color(0xB32E2521),
              size: 30,),),
              Text("Edit Profile", style: GoogleFonts.nunitoSans(
                    fontSize: 34,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF2E2521)
                  )), 
               SizedBox(width: 48),
              ],
            ),
          ),
          Expanded(
            child: Container(
              padding: EdgeInsets.all(20),
              width: double.infinity,
              decoration: BoxDecoration(
                color: Color(0x809992BF),
                borderRadius: BorderRadius.only(topLeft: Radius.circular(70),
                topRight: Radius.circular(70)),
              ),
              child: Column(
                children: [
                  CircleAvatar(
                    backgroundColor: Colors.white,
                    radius: 30,
                    child: Icon(Icons.person,
                    size: 30,
                    color: Color(0xB32E2521),),
                  ),
                  SizedBox(height: 6),
                  Text("Change Photo", style: GoogleFonts.nunitoSans(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xB32E2521)
                    )),
                    SizedBox(height: 16),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 14, left: 14),
                          child: Text("Display Name", style: GoogleFonts.hind(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Color(0xB32E2521)
                           )),
                        ),
                         
                         Padding(
                           padding: const EdgeInsets.all(14.0),
                           child: TextField(
                              decoration: InputDecoration(border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(40),
                                borderSide: BorderSide.none
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderSide: BorderSide(color: Colors.grey),
                                borderRadius: BorderRadius.circular(40),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderSide: BorderSide(color: Color(0xFF9992BF)),
                                borderRadius: BorderRadius.circular(40),
                              ),
                              filled: true,
                              fillColor: Color(0xFFDAD6EB)
                              ),
                            
                            ),
                         ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                         padding: const EdgeInsets.only(top: 14, left: 14),
                         child: Text("Username", style: GoogleFonts.hind(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Color(0xB32E2521)
                     )),
                       ),
                       Padding(
                          padding: const EdgeInsets.all(14.0),
                          child: TextField(
                            decoration: InputDecoration(border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(40)
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide(color: Colors.grey),
                              borderRadius: BorderRadius.circular(40)
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(color: Color(0xFF9992BF)),
                              borderRadius: BorderRadius.circular(40)
                            ),
                            filled: true,
                            fillColor: Color(0xFFDAD6EB)
                            ),
                          
                          ),
                        ),
                      ],
                    ),
                     Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                         padding: const EdgeInsets.only(top: 14, left: 14),
                         child: Text("Bio", style: GoogleFonts.hind(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Color(0xB32E2521)
                     )),
                       ),
                       Padding(
                          padding: const EdgeInsets.all(14.0),
                          child: TextField(
                            maxLines: null,
                            minLines: 2,
                            maxLength: 120,
                            decoration: InputDecoration(border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(40)
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide(color: Colors.grey),
                              borderRadius: BorderRadius.circular(40),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(color: Color(0xFF9992BF)),
                              borderRadius: BorderRadius.circular(40),
                            ),
                            filled: true,
                            fillColor: Color(0xFFDAD6EB)
                            ),
                            onChanged: (_) => setState(() {}),
                          
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 24),
                     Container(
                            margin: EdgeInsets.fromLTRB(16, 8, 16, 16),
                            height: 50,
                            width: 280,
                            decoration: BoxDecoration(
                              color: Color(0xFF9992BF),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: InkWell(
                              borderRadius: BorderRadius.circular(20),
                              onTap: (){
                                print("Save");
                              },
                             child: Center(child: Text("Save", style: GoogleFonts.hind(
                              fontSize: 20,
                              fontWeight: FontWeight.w500,
                              color: Colors.white,
                             ) )),
                            ),
                            
                            )
                ],
              ),
            ),
          )
        ],
     ),
    );
  }
}