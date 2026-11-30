import 'package:flutter/material.dart';
import 'package:gift_list_app/Colors/appcolour.dart';
import 'package:gift_list_app/Veiw/homescreen.dart';
import 'package:gift_list_app/Veiw/profilescreen.dart';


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

      // Display pages
      body: IndexedStack(
        index: currentIndex,
        children: pages,
      ),

      // Add Button
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: MainColour.purple,
        foregroundColor: Colors.white,
        shape: const CircleBorder(),
        child: const Icon(Icons.add, size: 30),
      ),

      floatingActionButtonLocation:
          FloatingActionButtonLocation.centerDocked,

      // Bottom Navigation
      bottomNavigationBar: ClipRRect(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(15),
          topRight: Radius.circular(15),
        ),

        child: BottomAppBar(
          color: Colors.white,
          shape:  CircularNotchedRectangle(),
          notchMargin: 6,

          child: SizedBox(
            height: 45,

            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [

                // Home Button
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [

                    IconButton(
                      onPressed: () {
                        setState(() {
                          currentIndex = 0;
                        });
                      },
                      icon: Icon(
                        currentIndex == 0
                            ? Icons.home
                            : Icons.home_outlined,
                        color: currentIndex == 0
                            ? MainColour.purple
                            : Colors.grey,
                        size: 22,
                      ),
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                    ),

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

                const SizedBox(width: 50),

                // Profile Button
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [

                    IconButton(
                      onPressed: () {
                        setState(() {
                          currentIndex = 1;
                        });
                      },
                      icon: Icon(
                        currentIndex == 1
                            ? Icons.person
                            : Icons.person_outline,
                        color: currentIndex == 1
                            ? MainColour.purple
                            : Colors.grey,
                        size: 22,
                      ),
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                    ),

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

              ],
            ),
          ),
        ),
      ),
    );
  }
}