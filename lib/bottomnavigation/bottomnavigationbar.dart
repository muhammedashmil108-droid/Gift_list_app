import 'package:flutter/material.dart';
import 'package:gift_list_app/Colors/app_color.dart';
import 'package:gift_list_app/Veiw/home_screen.dart';
import 'package:gift_list_app/Veiw/profile_screen.dart';
import 'package:gift_list_app/navigations/move_page.dart';

class BottomNavigation extends StatefulWidget {
  const BottomNavigation({super.key});

  @override
  State<BottomNavigation> createState() => _BottomNavigationState();
}

 class _BottomNavigationState extends State<BottomNavigation> {
  int currentIndex = 0;

  final List<Widget> pages = [
    Homescreen(),
    Profilescreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: currentIndex,
        children: pages,
      ),

      // Add Button
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Movepage.goToLoginaddpage(context);
        },
        backgroundColor: MainColour.purple,
        foregroundColor: Colors.white,
        shape: const CircleBorder(),
        child: const Icon(Icons.add, size: 30),
      ),

      floatingActionButtonLocation:
          FloatingActionButtonLocation.centerDocked,

      // Bottom Navigation
      bottomNavigationBar: SafeArea(
        top: false,
        child: ClipRRect(
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(15),
            topRight: Radius.circular(15),
          ),
          child: BottomAppBar(
            color: Colors.white,
            shape:  CircularNotchedRectangle(),
            notchMargin: 6,
            padding: EdgeInsets.zero,
            height: 60,

            child: SizedBox(
              height: 45,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [

                  // Home Button
                  InkWell(
                    onTap: () {
                      setState(() {
                        currentIndex = 0;
                      });
                    },
                    child: Padding(
                      padding:  EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 3,
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            currentIndex == 0
                                ? Icons.home
                                : Icons.home_outlined,
                            color: currentIndex == 0
                                ? MainColour.purple
                                : Colors.grey,
                            size: 22,
                          ),

                           SizedBox(height: 2),

                          Text(
                            'Home',
                            style: TextStyle(
                              fontSize: 10,
                              color: currentIndex == 0
                                  ? MainColour.purple
                                  : Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Space for Add Button
                   SizedBox(width: 50),

                  // Profile Button
                  InkWell(
                    onTap: () {
                      setState(() {
                        currentIndex = 1;
                      });
                    },
                    child: Padding(
                      padding:  EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 3,
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            currentIndex == 1
                                ? Icons.person
                                : Icons.person_outline,
                            color: currentIndex == 1
                                ? MainColour.purple
                                : Colors.grey,
                            size: 22,
                          ),

                           SizedBox(height: 2),

                          Text(
                            'Profile',
                            style: TextStyle(
                              fontSize: 10,
                              color: currentIndex == 1
                                  ? MainColour.purple
                                  : Colors.grey,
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
        ),
      ),
    );
  }
}
