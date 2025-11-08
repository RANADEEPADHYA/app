import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomScaffoldHome extends StatelessWidget {
  final Widget? child;
  final bool showBackButton;
  final Widget? previousScreen;
  final int selectedIndex;
  final Function(int)? onItemTapped;
  final String? previousLevel;

  // AppBar controls
  final bool showAppBar;
  final bool showTitle;
  final bool showMenuButton;
  final String? title;

  const CustomScaffoldHome({
    super.key,
    this.child,
    this.showBackButton = false,
    this.previousScreen,
    this.selectedIndex = 0,
    this.onItemTapped,
    this.previousLevel,
    this.showAppBar = false,
    this.showTitle = false,
    this.showMenuButton = false,
    this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,

      appBar: showAppBar
          ? AppBar(
        backgroundColor: Colors.blue,
        elevation: 0,
        automaticallyImplyLeading: false,
        leadingWidth: 100,
        leading: showBackButton
            ? Padding(
          padding: const EdgeInsets.only(left: 8.0),
          child: GestureDetector(
            onTap: () {
              if (previousScreen != null) {
                Get.to(
                  previousScreen!,
                  transition: Transition.fade,
                );
              } else {
                Navigator.pop(context);
              }
            },
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.arrow_back_ios,
                  color: Colors.white,
                  size: 22,
                  shadows: [
                    Shadow(
                      color: Colors.blue.shade900,
                      offset: const Offset(1, 1),
                      blurRadius: 2,
                    ),
                  ],
                ),
                const SizedBox(width: 2),
                Text(
                  "Back",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    shadows: [
                      Shadow(
                        color: Colors.blue.shade900,
                        offset: const Offset(1, 1),
                        blurRadius: 2,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        )
            : null,
        title: showTitle
            ? Text(
          title ?? '',
          style: const TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.w900,
            shadows: [
              Shadow(
                color: Color(0xFF0D47A1),
                offset: Offset(1, 1),
                blurRadius: 2,
              ),
            ],
          ),
        )
            : null,
        centerTitle: true,
        actions: showMenuButton
            ? [
          PopupMenuButton<String>(
            color: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            elevation: 8,
            onSelected: (value) {
              switch (value) {
                case 'settings':
                  Get.snackbar("Settings", "Opening settings...");
                  break;
                case 'help':
                  Get.snackbar("Help", "Opening help section...");
                  break;
                case 'logout':
                  Get.snackbar("Logout", "You have been logged out.");
                  break;
              }
            },
            icon: Container(
              decoration: const BoxDecoration(
                color: Colors.blue,
                shape: BoxShape.circle,
              ),
              padding: const EdgeInsets.all(6),
              child: const Icon(
                Icons.more_vert,
                color: Colors.white,
                size: 26,
              ),
            ),
            itemBuilder: (context) => const [
              PopupMenuItem(
                value: 'settings',
                child: ListTile(
                  leading: Icon(Icons.settings, color: Colors.blue),
                  title: Text('Settings'),
                ),
              ),
              PopupMenuItem(
                value: 'help',
                child: ListTile(
                  leading: Icon(Icons.help_outline, color: Colors.green),
                  title: Text('Help'),
                ),
              ),
              PopupMenuItem(
                value: 'logout',
                child: ListTile(
                  leading: Icon(Icons.logout, color: Colors.red),
                  title: Text('Logout'),
                ),
              ),
            ],
          ),
          const SizedBox(width: 8),
        ]
            : [],
      )
          : null,
      // Updated Bottom Navigation Bar
      bottomNavigationBar: ClipRRect(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(40),
          topRight: Radius.circular(40),
        ),
        child: BottomAppBar(
          elevation: 10,
          color: Colors.white,
          child: SizedBox(
            height: 75,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _bottomItem(
                  icon: Icons.home_rounded,
                  index: 0,
                  isSelected: selectedIndex == 0,
                ),
                _bottomItem(
                  icon: Icons.dashboard_rounded,
                  index: 1,
                  isSelected: selectedIndex == 1,
                ),

                //  Center icon (formerly FAB)
                Container(
                  height: 60,
                  width: 60,
                  decoration: BoxDecoration(
                    color: const Color(0xFF1565C0),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.3),
                        blurRadius: 6,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Center(
                    child: IconButton(
                      onPressed: () {
                        Get.snackbar("Center Action", "You tapped the center icon!");
                      },
                      icon: const Icon(
                        Icons.center_focus_strong_rounded,
                        color: Colors.white,
                        size: 45,
                      ),
                      padding: EdgeInsets.zero, // removes default 8px padding
                      constraints: const BoxConstraints(), // prevents unwanted spacing
                    ),
                  ),
                ),


                _bottomItem(
                  icon: Icons.chat_rounded,
                  index: 4,
                  isSelected: selectedIndex == 4,
                ),
                _bottomItem(
                  icon: Icons.person_rounded,
                  index: 5,
                  isSelected: selectedIndex == 5,
                ),
              ],
            ),
          ),
        ),
      ),

      //  Body
      body: Stack(
        children: [
          Image.asset(
            'assets/images/wallpaper.jpg',
            fit: BoxFit.cover,
            width: double.infinity,
            height: double.infinity,
          ),
          SafeArea(child: child ?? const SizedBox()),
        ],
      ),
    );
  }

  //  Bottom navigation builder
  Widget _bottomItem({
    required IconData icon,
    required int index,
    required bool isSelected,
  }) {
    return Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(0),
        onTap: () => onItemTapped?.call(index),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          height: 75,
          color: isSelected ? const Color(0xFFE3F2FD) : Colors.transparent,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 28,
                color: isSelected ? const Color(0xFF1565C0) : Colors.black54,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
