import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ineedacar/login_page.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
            backgroundColor: Colors.blue.shade900, title: Text('Profile')),
        body: Container(
          child: ListView(
            children: [
              SizedBox(
                height: 15,
              ),
              Center(
                child: Stack(
                  children: [
                    Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                          border: Border.all(width: 3, color: Colors.white),
                          boxShadow: [
                            BoxShadow(
                                spreadRadius: 1,
                                blurRadius: 10,
                                color: Colors.black.withOpacity(0.1),
                                offset: Offset(0, 10))
                          ],
                          shape: BoxShape.circle,
                          image: DecorationImage(
                              fit: BoxFit.cover,
                              image: AssetImage(
                                  'assets/icons/blank-profile.jpg'))),
                    ),
                    // Edit button
                    Positioned(
                        bottom: 0,
                        right: 0,
                        child: Container(
                          height: 30,
                          width: 30,
                          decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(width: 2, color: Colors.white),
                              color: Colors.blue.shade900),
                          child: Icon(
                            Icons.edit,
                            size: 20,
                            color: Colors.white,
                          ),
                        ))
                  ],
                ),
              ),

              // User Profile Bio
              SizedBox(height: 10),
              Center(
                child: Text(
                  'John Doe',
                  style:
                      GoogleFonts.openSans(color: Colors.black, fontSize: 25),
                ),
              ),
              SizedBox(height: 10),
              Center(
                child: Text(
                  'johndoedummy@gmail.com',
                  style:
                      GoogleFonts.openSans(color: Colors.black, fontSize: 12),
                ),
              ),
              SizedBox(height: 10),
              Center(
                child: Text(
                  '0821-4832-2912',
                  style:
                      GoogleFonts.openSans(color: Colors.black, fontSize: 12),
                ),
              ),
              Divider(
                height: 15,
                thickness: 2,
              ),

              // Settings Menu
              GestureDetector(
                onTap: () {
                  showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return AlertDialog(
                          title: Text("Change Password"),
                          content: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text("Option 1"),
                              Text("Option 2"),
                              Text("Option 3"),
                            ],
                          ),
                          actions: [
                            TextButton(
                                onPressed: () {
                                  Navigator.of(context).pop();
                                },
                                child: Text("Close"))
                          ],
                        );
                      });
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(
                      width: 8,
                    ),
                    Text('Change Password',
                        style: GoogleFonts.openSans(
                            color: Colors.grey.shade600,
                            fontSize: 18,
                            fontWeight: FontWeight.w600)),
                    Icon(
                      Icons.arrow_forward_ios,
                      color: Colors.blue.shade900,
                    ),
                  ],
                ),
              ),
              Divider(
                height: 15,
                thickness: 2,
              ),
              GestureDetector(
                onTap: () {
                  showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return AlertDialog(
                          title: Text("Change Phone Number"),
                          content: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text("Option 1"),
                              Text("Option 2"),
                              Text("Option 3"),
                            ],
                          ),
                          actions: [
                            TextButton(
                                onPressed: () {
                                  Navigator.of(context).pop();
                                },
                                child: Text("Close"))
                          ],
                        );
                      });
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(
                      width: 8,
                    ),
                    Text('Change Phone Number',
                        style: GoogleFonts.openSans(
                            color: Colors.grey.shade600,
                            fontSize: 18,
                            fontWeight: FontWeight.w600)),
                    Icon(
                      Icons.arrow_forward_ios,
                      color: Colors.blue.shade900,
                    ),
                  ],
                ),
              ),
              Divider(
                height: 15,
                thickness: 2,
              ),
              GestureDetector(
                onTap: () {
                  showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return AlertDialog(
                          title: Text("Change Name"),
                          content: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text("Option 1"),
                              Text("Option 2"),
                              Text("Option 3"),
                            ],
                          ),
                          actions: [
                            TextButton(
                                onPressed: () {
                                  Navigator.of(context).pop();
                                },
                                child: Text("Close"))
                          ],
                        );
                      });
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(
                      width: 8,
                    ),
                    Text('Change Name',
                        style: GoogleFonts.openSans(
                            color: Colors.grey.shade600,
                            fontSize: 18,
                            fontWeight: FontWeight.w600)),
                    Icon(
                      Icons.arrow_forward_ios,
                      color: Colors.blue.shade900,
                    ),
                  ],
                ),
              ),
              Divider(
                height: 15,
                thickness: 2,
              ),
              GestureDetector(
                onTap: () {
                  showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return AlertDialog(
                          title: Text("Change Email"),
                          content: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text("Option 1"),
                              Text("Option 2"),
                              Text("Option 3"),
                            ],
                          ),
                          actions: [
                            TextButton(
                                onPressed: () {
                                  Navigator.of(context).pop();
                                },
                                child: Text("Close"))
                          ],
                        );
                      });
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(
                      width: 8,
                    ),
                    Text('Change Email',
                        style: GoogleFonts.openSans(
                            color: Colors.grey.shade600,
                            fontSize: 18,
                            fontWeight: FontWeight.w600)),
                    Icon(
                      Icons.arrow_forward_ios,
                      color: Colors.blue.shade900,
                    ),
                  ],
                ),
              ),
              SizedBox(height: 30),
              Center(
                child: Container(
                  width: MediaQuery.of(context).size.width - 50.0,
                  height: 50.0,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25),
                      ),
                      backgroundColor: Colors.blue.shade900,
                    ),
                    onPressed: () {
                      Navigator.of(context).push(MaterialPageRoute(
                          builder: (context) => LoginScreen()));
                    },
                    child: Text(
                      'Log Out',
                      style: GoogleFonts.openSans(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ));
  }
}
