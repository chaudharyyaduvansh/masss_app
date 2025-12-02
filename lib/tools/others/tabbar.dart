/*import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

class TabBarView extends StatelessWidget {
   TabBarView({super.key});
  //final controller = Get.put(TabBarController());

  @override
  Widget build(BuildContext context) {
    return GetBuilder<TabBarController>(
        builder: (tabBarController){

          return Scaffold(
            bottomNavigationBar: SizedBox(
              height: 80,
              child: Obx(
                    () =>
                    BottomNavigationBar(
                      showSelectedLabels: true,
                      showUnselectedLabels: false,
                      currentIndex: controller.selectedIndex.value,
                      backgroundColor: const Color(0xFFFFFFFF),
                      type: BottomNavigationBarType.fixed,
                      selectedItemColor: const Color(0xff087F71),
                      unselectedItemColor: const Color(0xFF1c404e),
                      onTap: (index) =>
                      controller.selectedIndex.value = index,
                      items: [

                        //first Tab
                        BottomNavigationBarItem(icon: SvgPicture.asset(
                        'assets/svg/groupIcon.svg',
                        semanticsLabel: 'Group Icon',
                        color: const Color.fromRGBO(94, 94, 94, 1)
                    ),
                            label: '',
                            activeIcon: activeTabIcon(context,"groupIcon.svg"),
                        ),

                        //Second Tab
                        BottomNavigationBarItem(icon: SvgPicture.asset(
                            'assets/svg/rosterIcon.svg',
                            semanticsLabel: 'Group Icon',
                            color: const Color.fromRGBO(94, 94, 94, 1)
                        ),
                          label: '',
                          activeIcon: activeTabIcon(context,"rosterIcon.svg"),
                        ),

                        //third Tab
                        BottomNavigationBarItem(icon: SvgPicture.asset(
                            'assets/svg/messageIcon.svg',
                            semanticsLabel: 'Group Icon',
                            color: const Color.fromRGBO(94, 94, 94, 1)
                        ),
                          label: '',
                          activeIcon: activeTabIcon(context,"messageIcon.svg"),
                        ),

                        //fourth Tab
                        BottomNavigationBarItem(icon: SvgPicture.asset(
                            'assets/svg/locationIcon.svg',
                            semanticsLabel: 'Group Icon',
                            color: const Color.fromRGBO(94, 94, 94, 1)
                        ),
                          label: '',
                          activeIcon: activeTabIcon(context,"locationIcon.svg"),
                        ),

                        //fifth Tab
                        BottomNavigationBarItem(icon: SvgPicture.asset(
                            'assets/svg/resourceIcon.svg',
                            semanticsLabel: 'Group Icon',
                            color: const Color.fromRGBO(94, 94, 94, 1)
                        ),
                          label: '',
                          activeIcon: activeTabIcon(context,"resourceIcon.svg"),
                        ),

                        //six tab Tab
                        BottomNavigationBarItem(icon: SvgPicture.asset(
                            'assets/svg/profileIcon.svg',
                            semanticsLabel: 'Group Icon',
                            color: const Color.fromRGBO(94, 94, 94, 1)
                        ),
                          label: '',
                          activeIcon: activeTabIcon(context,"profileIcon.svg"),
                        ),
                      ],

                    ),
              ),
            ),
            body: Obx(() => controller.screens[controller.selectedIndex.value]),
          );
        });
  }

  Widget activeTabIcon(BuildContext context,String iconName){
    return Container(
      decoration: BoxDecoration(
          color: Color.fromRGBO(4, 18, 62, 1),
          borderRadius: BorderRadius.circular(5)
      ),
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: SvgPicture.asset(
            'assets/svg/$iconName',
            semanticsLabel: 'Group Icon',
            color: Colors.white
        ),
      ),
    );
  }
}*/
